defmodule Site.NotFoundPage do
  use Tableau.Page,
    layout: Site.RootLayout,
    permalink: "/404.html",
    title: "Not found"

  use Phoenix.Component

  def template(assigns) do
    ~H"""
    <section class="listing not-found">
      <p class="not-found__moai" aria-hidden="true">🗿</p>
      <h1 class="page-title">404, mendokusai.</h1>
      <p class="lede">
        There's nothing here. Too much trouble. <a href="/">Head back to the latest.</a>
      </p>
    </section>
    """
  end
end
