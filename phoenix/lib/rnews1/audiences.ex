defmodule Rnews1.Audiences do
  @moduledoc """
  The four C-suite audiences the daily send is planned around, and which
  sections of the archive each one reads.

  The corpus is filed by section, not by job title — twelve sections in twelve
  languages, the same set `publication_sections` seeds — so a title is nothing
  more than a named set of sections. Keeping that set here rather than in the
  controller means the send, the API and anything later that wants "the week
  for a CTO" all agree on what a CTO reads.

  Two consequences of twelve general sections are worth saying out loud. A
  section can serve more than one title: Business is the market half of a CEO's
  week and the margin half of a CFO's. And CRO and CFO/COO overlap on Business
  and Technology, because nothing in the archive distinguishes a sales-tooling
  story from an operations one. Separating those properly needs new sections on
  the publication, not a cleverer mapping here.
  """

  # Ordered as the week is sent: Monday through Thursday. `sections` are
  # matched case-insensitively against stories.category, which is why they are
  # written the way the archive displays them.
  @audiences [
    %{
      title: "ceo",
      label: "CEOs",
      covers: "vision, M&A, market shifts, and board-level strategy",
      sections: ["Business", "World", "USA"]
    },
    %{
      title: "cro",
      label: "CROs",
      covers: "pipeline velocity, enterprise sales tools, and revenue growth",
      sections: ["Business", "Technology", "AI"]
    },
    %{
      title: "cto",
      label: "CTOs",
      covers: "infrastructure, AI integration, security, and tech stack ROI",
      sections: ["Technology", "AI", "Compliance"]
    },
    %{
      title: "cfo-coo",
      label: "CFOs & COOs",
      covers: "margin optimization, operational efficiency, and risk management",
      sections: ["Business", "Compliance", "Technology"]
    }
  ]

  # What a caller might reasonably type for each title. A URL is written by
  # hand more often than it is generated, so the plural, the bare word and the
  # halves of the joint title all resolve rather than 422.
  @aliases %{
    "ceos" => "ceo",
    "chief-executive" => "ceo",
    "cros" => "cro",
    "chief-revenue" => "cro",
    "ctos" => "cto",
    "chief-technology" => "cto",
    "cfo" => "cfo-coo",
    "cfos" => "cfo-coo",
    "coo" => "cfo-coo",
    "coos" => "cfo-coo",
    "cfos-coos" => "cfo-coo",
    "cfo-and-coo" => "cfo-coo"
  }

  def all, do: @audiences

  def titles, do: Enum.map(@audiences, & &1.title)

  @doc """
  The audience a path segment names, or nil.

  Anything that is not a letter or a digit becomes a hyphen before the lookup,
  so "CFOs & COOs", "cfo_coo" and "cfos-coos" all arrive as the same key.
  """
  def find(title) do
    key = normalise(title)

    Enum.find(@audiences, &(&1.title == key))
  end

  defp normalise(title) do
    slug =
      title
      |> to_string()
      |> String.downcase()
      |> String.replace(~r/[^a-z0-9]+/, "-")
      |> String.trim("-")

    Map.get(@aliases, slug, slug)
  end
end
