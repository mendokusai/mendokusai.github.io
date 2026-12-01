defmodule Site.HomePage do
  use Tableau.Page,
    layout: Site.RootLayout,
    permalink: "/"

  use Phoenix.Component
  import Site.Components

  def template(assigns) do
    assigns = Map.put(assigns, :sorted_tags, sorted_tags(assigns.tags))

    ~H"""
    <section class="listing">
      <h1 class="page-title">Latest</h1>
      <p class="lede">
        Notes from a software engineer who writes Elixir by day, parents by night,
        and draws badly in the margins.
      </p>

      <nav :if={length(@sorted_tags) >= 2} class="tag-chips" aria-label="Tags">
        <a :for={{tag, posts} <- @sorted_tags} class="chip" href={tag.permalink}>
          {tag.tag}<span class="chip__count">·{length(posts)}</span>
        </a>
      </nav>

      <ul :if={@posts != []} class="post-list">
        <.post_item :for={post <- @posts} post={post} tags={@tags} />
      </ul>
      <p :if={@posts == []} class="empty">
        Nothing yet. Give it a minute. <span aria-hidden="true">🗿</span>
      </p>
    </section>
    """
  end
end
