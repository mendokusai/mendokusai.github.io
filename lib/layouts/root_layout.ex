defmodule Site.RootLayout do
  use Tableau.Layout
  use Phoenix.Component
  import Site.Components

  @description "Ryan Pauley: software engineer, Elixir enjoyer, occasional speaker, drawer of bad doodles."

  # Runs before first paint so there's no flash of the wrong theme.
  # First visit of a session (and no saved choice, and motion allowed) gets the
  # obnoxious shock; site.js settles it down after a few seconds.
  @boot_script """
  (function () {
    var d = document.documentElement;
    var saved = null;
    try { saved = localStorage.getItem("theme"); } catch (e) {}
    var system = matchMedia("(prefers-color-scheme: dark)").matches ? "dark" : "light";
    var calm = matchMedia("(prefers-reduced-motion: reduce)").matches;
    var shocked = false;
    try { shocked = sessionStorage.getItem("shocked") === "1"; } catch (e) {}
    d.dataset.theme = saved || system;
    if (!saved && !calm && !shocked) { d.dataset.theme = "obnoxious"; d.dataset.shock = ""; }
  })();
  """

  def template(assigns) do
    home? = assigns.page[:permalink] == "/"
    {:ok, config} = Tableau.Config.get()

    assigns =
      assigns
      |> Map.put(:home?, home?)
      |> Map.put(:site_url, config.url)
      |> Map.put(:full_title, full_title(assigns.page))
      |> Map.put(
        :description,
        assigns.page[:summary] || assigns.page[:description] || @description
      )
      |> Map.put(:custom_image?, !!assigns.page[:image])
      |> Map.put(:image_url, image_url(assigns.page[:image] || "/images/og.jpg", config.url))
      |> Map.put(:goatcounter, Application.get_env(:site, :goatcounter))
      |> Map.put(:boot_script, @boot_script)
      |> Map.put(:dev?, Mix.env() == :dev)

    ~H"""
    <!DOCTYPE html>
    <html lang="en">
      <head>
        <meta charset="utf-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>{@full_title}</title>
        <meta name="description" content={@description} />
        <meta name="color-scheme" content="light dark" />
        <link rel="canonical" href={@site_url <> (@page[:permalink] || "/")} />
        <link rel="alternate" type="application/rss+xml" title="mendokusai!" href="/feed.xml" />
        <link
          rel="icon"
          href="data:image/svg+xml,<svg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 100 100%22><text y=%22.9em%22 font-size=%2290%22>🗿</text></svg>"
        />

        <meta
          property="og:type"
          content={if @page[:__tableau_post_extension__], do: "article", else: "website"}
        />
        <meta property="og:title" content={@page[:title] || "mendokusai!"} />
        <meta property="og:description" content={@description} />
        <meta property="og:url" content={@site_url <> (@page[:permalink] || "/")} />
        <meta property="og:image" content={@image_url} />
        <%!-- Only the default card's size is known; a post's own `image:` could be any size. --%>
        <meta :if={!@custom_image?} property="og:image:width" content="1200" />
        <meta :if={!@custom_image?} property="og:image:height" content="630" />
        <meta name="twitter:card" content="summary_large_image" />

        <link rel="preload" href="/fonts/inter-var.woff2" as="font" type="font/woff2" crossorigin />
        <link rel="preload" href="/fonts/dela-gothic-one.woff2" as="font" type="font/woff2" crossorigin />
        <%!-- The banner is masked by this; preload so it doesn't paint late. --%>
        <link :if={@home?} rel="preload" href="/images/brush/brush.png" as="image" />
        <link rel="stylesheet" href="/css/site.css" />
        <script>
          <%= Phoenix.HTML.raw(@boot_script) %>
        </script>
        <script src="/js/site.js" defer>
        </script>
        <script
          :if={@goatcounter}
          data-goatcounter={"https://#{@goatcounter}.goatcounter.com/count"}
          async
          src="//gc.zgo.at/count.js"
        >
        </script>
      </head>

      <body class={if @home?, do: "is-home", else: "is-inner"}>
        <a class="skip" href="#content">Skip to content</a>

        <%!-- Three layers: magenta, the giant cropped kanji, and (in the dock) the romaji. --%>
        <header :if={@home?} class="hero">
          <a href="/" class="hero__kanji" lang="ja" aria-label="mendokusai! home">面倒くさい</a>
          <p class="hero__sub">Ryan Pauley · internet::applications</p>
        </header>

        <div class="shell">
          <aside class="dock" data-dock>
            <a href="/" class="dock__mark" aria-label="mendokusai! home">
              <.wordmark class="wordmark--dock" />
            </a>
            <button
              type="button"
              class="menu-button"
              data-menu-button
              aria-expanded="false"
              aria-controls="dock-menu"
              aria-label="Menu"
            >
              <span class="menu-button__closed">🍔</span><span class="menu-button__open">🍽️</span>
            </button>
            <div class="dock__menu" id="dock-menu">
              <.nav current={@page[:permalink]} />
              <.theme_toggle />
            </div>
          </aside>

          <main id="content" class="content">
            {render(@inner_content)}
          </main>
        </div>

        <footer class="footer">
          <ul class="footer__links">
            <li :for={link <- links()}><a href={link.href}>{link.label}</a></li>
          </ul>
          <p class="footer__note">
            © Ryan Pauley · built with Elixir &amp; mild obsession
            <span class="moai" aria-hidden="true">🗿</span>
          </p>
        </footer>

        {if @dev?, do: Phoenix.HTML.raw(apply(TableauDevServer, :live_reload, [assigns]))}
      </body>
    </html>
    """
    |> Phoenix.HTML.Safe.to_iodata()
  end

  # Social cards need absolute URLs. `image:` can be a site path or a full URL.
  defp image_url("http" <> _ = url, _site_url), do: url
  defp image_url(path, site_url), do: site_url <> "/" <> String.trim_leading(path, "/")

  defp full_title(page) do
    case page[:title] do
      nil -> "mendokusai! · Ryan Pauley"
      title -> "#{title} · mendokusai!"
    end
  end
end
