import Config

# Swap to https://ryanpauley.com when the domain moves over.
config :tableau, :config, url: "https://mendokusai.github.io"
config :tableau, Tableau.PostExtension, future: false
config :site, show_drafts: false
