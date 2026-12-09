defmodule Rnews1Web.CSuiteTest do
  @moduledoc """
  `/api/csuite/:title` is what the daily send will read: Monday's CEOs,
  Tuesday's CROs, Wednesday's CTOs, Thursday's CFOs and COOs. The archive is
  filed by section and knows nothing about job titles, so the thing under test
  is mostly the mapping between them — plus the two rules the response shares
  with every other archive surface, that a date comes from Postgres and that
  one publication never serves another's stories.
  """
  use Rnews1Web.ConnCase, async: false
  alias Rnews1.{Audiences, Publications}

  # Fixture dates are counted by Postgres, like the window they are tested
  # against. A Date.utc_today() here would drift from `current_date` on a
  # server that is not keeping UTC, and the test would fail at a time of day.
  defp days_ago(n), do: DB.value("SELECT to_char(current_date - $1::int, 'YYYY-MM-DD')", [n])

  defp filed(section, days, attrs \\ %{}) do
    slug = Map.get(attrs, :slug, "#{String.downcase(section)}-#{days}-days-ago")

    archive_story(
      Map.merge(
        %{
          category: section,
          slug: slug,
          translation_key: "group-#{slug}",
          headline: "#{section} story from #{days} days ago",
          standfirst: "What the #{section} desk filed.",
          issue_date: days_ago(days),
          published_at: DateTime.utc_now()
        },
        attrs
      )
    )
  end

  defp ask(conn, title, query \\ "") do
    conn |> get("/api/csuite/#{title}#{query}") |> json_of()
  end

  test "answers five of the week's stories for a title, newest first", %{conn: conn} do
    for days <- 0..6, do: filed("Business", days)

    body = ask(conn, "ceo")

    assert body["title"] == "ceo" and body["label"] == "CEOs"
    assert body["count"] == 5 and length(body["items"]) == 5
    assert Enum.map(body["items"], & &1["date"]) == Enum.map(0..4, &days_ago/1)

    first = hd(body["items"])
    assert first["title"] == "Business story from 0 days ago"
    assert first["summary"] == "What the Business desk filed."
    assert first["section"] == "Business"

    assert first["url"] ==
             "https://www.rnews1.test/en/business/business-0-days-ago/#{days_ago(0)}"
  end

  test "reads the sections that title's job touches and no others", %{conn: conn} do
    for section <- ~w(Business Technology AI Compliance World USA Sports Health),
        do: filed(section, 1)

    sections = fn title ->
      conn |> ask(title) |> Map.fetch!("items") |> Enum.map(& &1["section"]) |> Enum.sort()
    end

    assert sections.("ceo") == ~w(Business USA World)
    assert sections.("cro") == ~w(AI Business Technology)
    assert sections.("cto") == ~w(AI Compliance Technology)
    assert sections.("cfo-coo") == ~w(Business Compliance Technology)

    for title <- Audiences.titles() do
      refute "Sports" in sections.(title)
      refute "Health" in sections.(title)
    end
  end

  test "every section a title reads is a section the archive actually publishes", %{conn: _conn} do
    published = Publications.default().id |> Publications.section_names() |> MapSet.new()

    for audience <- Audiences.all(), section <- audience.sections do
      assert MapSet.member?(published, section),
             "#{audience.label} reads #{section}, which the archive does not publish"
    end
  end

  test "keeps to the past week, and says which days that was", %{conn: conn} do
    filed("Business", 2)
    filed("Business", 30)

    body = ask(conn, "ceo")

    assert body["count"] == 1
    assert hd(body["items"])["date"] == days_ago(2)
    assert body["window"] == %{"days" => 7, "from" => days_ago(6), "to" => days_ago(0)}

    # A send reaching further back has to ask for it, and is told what it got.
    wider = ask(conn, "ceo", "?days=60")

    assert wider["count"] == 2 and wider["window"]["days"] == 60 and
             wider["window"]["from"] == days_ago(59)

    # Anything that is not a usable number of days is the week again.
    for bad <- ["?days=0", "?days=400", "?days=-7", "?days=last-tuesday", "?days="] do
      assert ask(conn, "ceo", bad)["window"]["days"] == 7
    end
  end

  test "puts the day the story is filed under in the date and the URL, not the UTC one", %{
    conn: conn
  } do
    # Filed on the 29th at 18:11 -07:00, which is the 30th in UTC.
    filed("Business", 1, %{slug: "an-evening-story", published_at: ~U[2026-08-30 01:11:00Z]})

    item = conn |> ask("ceo") |> Map.fetch!("items") |> hd()

    assert item["date"] == days_ago(1)
    assert String.ends_with?(item["url"], "/en/business/an-evening-story/#{days_ago(1)}")
  end

  test "carries a thumbnail key on every item, and it is null, because there is no image", %{
    conn: conn
  } do
    filed("Technology", 1)

    item = conn |> ask("cto") |> Map.fetch!("items") |> hd()

    assert Map.has_key?(item, "thumbnail") and item["thumbnail"] == nil
    assert Enum.sort(Map.keys(item)) == ~w(date id section summary thumbnail title url)
  end

  test "serves the house archive, never another publication's stories", %{conn: conn} do
    other =
      DB.one(
        "INSERT INTO publications(slug, name, hostname, languages) VALUES($1,$2,$3,$4) RETURNING *",
        ["partner", "Partner Paper", "partner.rnews1.test", ["en"]]
      )

    filed("Business", 1)
    filed("Business", 0, %{slug: "someone-elses-scoop", publication_id: other.id})

    headlines = conn |> ask("ceo") |> Map.fetch!("items") |> Enum.map(& &1["title"])

    assert headlines == ["Business story from 1 days ago"]
  end

  test "answers only in English, whatever else the archive runs", %{conn: conn} do
    filed("Business", 1, %{slug: "la-noticia", language: "es"})
    filed("Business", 2)

    body = ask(conn, "ceo")

    assert body["language"] == "en" and body["count"] == 1
    assert hd(body["items"])["url"] =~ "/en/business/"
  end

  test "names the four titles when the one asked for is not one of them", %{conn: conn} do
    response = get(conn, "/api/csuite/head-of-vibes")

    assert response.status == 422
    body = json_of(response)
    assert body["error"] =~ "ceo, cro, cto, cfo-coo"
    assert Enum.map(body["titles"], & &1["title"]) == ~w(ceo cro cto cfo-coo)
    assert Enum.map(body["titles"], & &1["label"]) == ["CEOs", "CROs", "CTOs", "CFOs & COOs"]
  end

  test "takes a title the way someone would write it", %{conn: conn} do
    filed("Business", 1)
    filed("Compliance", 1)

    for written <- ["CEO", "ceos", "CEOs"], do: assert(ask(conn, written)["title"] == "ceo")

    for written <- ["cfo", "coo", "cfos-coos", "CFOs%20&%20COOs"],
        do: assert(ask(conn, written)["title"] == "cfo-coo")
  end

  test "is public, cacheable and asks nobody to sign in", %{conn: conn} do
    filed("Technology", 1)

    for path <- ["/api/csuite", "/api/csuite/cto"] do
      response = get(conn, path)
      assert response.status == 200
      assert header(response, "cache-control") == "public, max-age=600"
    end

    titles = conn |> get("/api/csuite") |> json_of() |> Map.fetch!("titles")
    assert Enum.map(titles, & &1["title"]) == Audiences.titles()
    assert hd(titles)["covers"] =~ "board-level strategy"
  end

  test "answers an empty week with an empty list, not an error", %{conn: conn} do
    body = ask(conn, "cro")

    assert body["count"] == 0 and body["items"] == []
    assert body["sections"] == ["Business", "Technology", "AI"]
  end
end
