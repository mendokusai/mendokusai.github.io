defmodule Site.TagLayout do
  use Tableau.Layout, layout: Site.RootLayout
  use Phoenix.Component
  import Site.Components

  def template(assigns) do
    ~H"""
    <section class="listing">
      <p class="eyebrow"><a href="/tags">tags</a> /</p>
      <h1 class="page-title">#{@page.tag}</h1>
      <ul class="post-list">
        <.post_item :for={post <- @page.posts} post={post} tags={@tags} />
      </ul>
    </section>
    """
  end
end
