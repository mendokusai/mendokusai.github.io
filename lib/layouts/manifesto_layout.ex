defmodule Site.ManifestoLayout do
  use Tableau.Layout, layout: Site.RootLayout
  use Phoenix.Component

  def template(assigns) do
    ~H"""
    <article class="manifesto">
      <p class="eyebrow">a manifesto, of sorts</p>
      <div class="prose manifesto__body">
        {Phoenix.HTML.raw(render(@inner_content))}
      </div>
    </article>
    """
  end
end
