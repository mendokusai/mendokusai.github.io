import Config

config :tableau, :reloader,
  patterns: [
    ~r"^lib/.*.ex",
    ~r"^(_posts|_pages|_data)/.*.(md|yml)",
    ~r"^extra/.*.(css|js|svg)"
  ]

config :web_dev_utils, :reload_log, true

config :tableau, :config,
  url: "http://localhost:4999",
  converters: [md: Tableau.MDExExtension]

config :mdex_native, :syntax_highlighter, :lumis

config :tableau, Tableau.MDExExtension,
  extension: [
    table: true,
    header_id_prefix: "",
    tasklist: true,
    strikethrough: true,
    autolink: true,
    alerts: true,
    shortcodes: true,
    footnotes: true
  ],
  render: [unsafe: true],
  syntax_highlight: [
    engine: :lumis,
    opts: [
      formatter:
        {:html_multi_themes,
         themes: [light: "catppuccin_latte", dark: "dracula"], default_theme: "light-dark()"}
    ]
  ]

config :tableau, Tableau.PageExtension, enabled: true

config :tableau, Tableau.PostExtension,
  enabled: true,
  dir: ["_posts"],
  layout: Site.PostLayout

config :tableau, Tableau.TagExtension,
  enabled: true,
  layout: Site.TagLayout,
  permalink: "/tags"

config :tableau, Tableau.DataExtension, enabled: true
config :tableau, Tableau.SitemapExtension, enabled: true

config :tableau, Tableau.RSSExtension,
  enabled: true,
  title: "mendokusai!",
  description: "Ryan Pauley writes about software, Elixir, and whatever else."

config :elixir, :time_zone_database, Tz.TimeZoneDatabase

# Site-wide knobs read by the layouts.
config :site,
  goatcounter: "mendokusai",
  author: "Ryan Pauley"

import_config "#{Mix.env()}.exs"
