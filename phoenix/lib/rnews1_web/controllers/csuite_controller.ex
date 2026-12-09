defmodule Rnews1Web.CSuiteController do
  @moduledoc """
  The week's archive stories for one C-suite title, as JSON.

  This lives on the app host rather than on www or a customer's host. www is
  the editorial archive — HTML pages, a sitemap and feeds a reader or a crawler
  asks for — and a customer's host must only ever serve that customer's own
  stories, which is the whole point of `SiteRouter`. What this answers with is
  the house archive, read by anything we build on top of it: the daily send
  first, and a widget or a partner integration after. That is the app's API.

  Public and cacheable, like the feeds: there is nothing per-reader in the
  response and no identifier in the request, so an edge cache in front of it
  serves every caller the same five stories.
  """
  use Rnews1Web, :controller
  alias Rnews1.{Audiences, Publications, Stories}
  alias Rnews1.Util.Hosts

  @items 5
  @window_days 7
  @max_days 365
  @language "en"

  # Ten minutes, as the archive's own section pages use. The archive is written
  # once a day, so anything shorter only costs requests.
  @cache_seconds 600

  @doc "The titles this endpoint answers for, and what each one covers."
  def index(conn, _params) do
    conn
    |> public_cache(@cache_seconds)
    |> json(%{titles: Enum.map(Audiences.all(), &describe/1)})
  end

  @doc """
  Five stories for one title.

  An unknown title is a 422 rather than a 404: the route is right and the
  archive is there, it is the value that cannot be used. The body names the
  four that can be, so a caller who guessed wrong does not have to go looking.
  """
  def show(conn, %{"title" => title} = params) do
    case Audiences.find(title) do
      nil ->
        conn
        |> put_status(422)
        |> json(%{
          error: "Unknown title. Ask for one of: #{Enum.join(Audiences.titles(), ", ")}.",
          titles: Enum.map(Audiences.all(), &describe/1)
        })

      audience ->
        conn |> public_cache(@cache_seconds) |> json(edition(audience, days(params)))
    end
  end

  defp edition(audience, days) do
    publication = Publications.default()
    window = Stories.section_window(days)

    stories =
      Stories.recent_for_sections(%{
        publication_id: publication.id,
        sections: audience.sections,
        language: @language,
        days: days,
        limit: @items
      })

    origin = Hosts.publication_origin(publication)

    %{
      title: audience.title,
      label: audience.label,
      covers: audience.covers,
      sections: audience.sections,
      language: @language,
      window: %{days: days, from: window.starts, to: window.ends},
      count: length(stories),
      items: Enum.map(stories, &item(origin, &1))
    }
  end

  @doc """
  One story, as the send and a widget both want it.

  `thumbnail` is always null, and is here all the same. There is no image: no
  column on `stories`, no stored asset, and no source article to take one from
  — it is discarded the moment a story is written. A key that is always present
  and always null says that plainly and keeps the shape stable if pictures ever
  arrive; omitting it would have every consumer guess, and filling it with a
  placeholder service would be a URL we made up.
  """
  def item(origin, story) do
    %{
      id: story.id,
      title: story.headline,
      summary: story.standfirst,
      section: story.category,
      date: story.date_slug,
      url: origin <> "/" <> Rnews1Web.Archive.path_for(story),
      thumbnail: nil
    }
  end

  defp describe(audience) do
    %{
      title: audience.title,
      label: audience.label,
      covers: audience.covers,
      sections: audience.sections
    }
  end

  # The week is the default and the only thing a caller needs. `days` is here
  # because the archive does not always publish daily, and a send that has to
  # reach further back should say so in the request and have it reported back
  # in the response, rather than the endpoint quietly widening the window and
  # calling month-old news this week's. A year is the ceiling — the query is
  # bounded by the LIMIT either way, but a window nobody can read as a window
  # is not worth answering.
  defp days(params) do
    case Integer.parse(to_string(params["days"] || @window_days)) do
      {n, ""} when n >= 1 and n <= @max_days -> n
      _ -> @window_days
    end
  end
end
