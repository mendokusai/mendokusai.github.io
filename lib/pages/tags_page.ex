defmodule Site.TagsPage do
  use Tableau.Page,
    layout: Site.RootLayout,
    permalink: "/tags",
    title: "Tags"

  use Phoenix.Component
  import Site.Components

  def template(assigns) do
    assigns = Map.put(assigns, :sorted_tags, sorted_tags(assigns.tags))

    ~H"""
    <section class="listing">
      <h1 class="page-title">Tags</h1>
      <nav class="tag-chips tag-chips--big" aria-label="Tags">
        <a :for={{tag, posts} <- @sorted_tags} class="chip" href={tag.permalink}>
          {tag.tag}<span class="chip__count">·{length(posts)}</span>
        </a>
      </nav>
      <p :if={@sorted_tags == []} class="empty">No tags yet.</p>
    </section>
    """
  end
end
