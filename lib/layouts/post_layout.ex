defmodule Site.PostLayout do
  use Tableau.Layout, layout: Site.RootLayout
  use Phoenix.Component
  import Site.Components

  def template(assigns) do
    ~H"""
    <article class="post">
      <header class="post__header">
        <p :if={@page[:draft]} class="draft-banner">draft · only visible locally</p>
        <h1 class="post__title">{@page.title}</h1>
        <div class="meta">
          <time datetime={iso(@page.date)}>{date(@page.date)}</time>
          <span>{@page.reading_minutes} min read</span>
          <span :for={t <- @page.tags}><a class="tag" href={tag_href(@tags, t)}>#{t}</a></span>
        </div>
      </header>
      <div class="prose">
        {Phoenix.HTML.raw(render(@inner_content))}
      </div>
      <footer class="post__footer">
        <a href="/">← all writing</a>
        <a href="/feed.xml">rss</a>
      </footer>
    </article>
    """
  end
end
