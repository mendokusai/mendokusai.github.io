defmodule Site.SightingsPage do
  use Tableau.Page,
    layout: Site.RootLayout,
    permalink: "/sightings",
    title: "Sightings"

  use Phoenix.Component
  import Site.Components

  @kinds %{
    "talk" => {"🎤", "talk"},
    "podcast" => {"🎧", "podcast"},
    "post" => {"📝", "guest post"},
    "interview" => {"🗣️", "interview"},
    "meetup" => {"🍕", "meetup"},
    "video" => {"📺", "video"}
  }

  def template(assigns) do
    sightings =
      (assigns.data["sightings"] || [])
      |> Enum.sort_by(&to_string(&1["date"]), :desc)

    assigns = assigns |> Map.put(:sightings, sightings) |> Map.put(:kinds, @kinds)

    ~H"""
    <section class="listing">
      <h1 class="page-title">Sightings</h1>
      <p class="lede">Places I've shown up and talked, out loud or otherwise.</p>
      <ul class="sightings">
        <li :for={s <- @sightings} class="sighting">
          <span class="sighting__kind" title={elem(Map.get(@kinds, s["kind"], {"👀", s["kind"]}), 1)}>
            {elem(Map.get(@kinds, s["kind"], {"👀", s["kind"]}), 0)}
          </span>
          <div>
            <p class="sighting__title">{s["title"]}</p>
            <div class="meta">
              <time>{date(s["date"])}</time>
              <span>{s["where"]}</span>
              <a :for={{label, href} <- links(s)} href={href}>{label}</a>
            </div>
          </div>
        </li>
      </ul>
      <p :if={@sightings == []} class="empty">
        No sightings yet. Bigfoot status. <span aria-hidden="true">🗿</span>
      </p>
    </section>
    """
  end

  defp links(s), do: (s["links"] || %{}) |> Enum.sort()
end
