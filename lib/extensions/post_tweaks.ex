defmodule Site.PostTweaks do
  @moduledoc """
  Runs after `Tableau.PostExtension` (priority 100) and before tags and RSS
  (priority 200), so everything downstream sees the tweaked posts.

    * Drops `draft: true` posts unless `config :site, show_drafts: true` (dev only).
    * Permalink is `/post/:slug`. The slug comes from the filename with any date
      prefix removed (`20261201-a-decade-later.md` -> `a-decade-later`), or from a
      `slug:` frontmatter key.
    * Adds `:reading_minutes`.
    * Expands `{% doodle file.svg margin "caption" %}` lines. See `Site.Doodle`.
    * Swaps `:name:` for custom emoji images. See `Site.Emoji`.
  """
  use Tableau.Extension, key: :post_tweaks, priority: 150

  @words_per_minute 230

  @impl Tableau.Extension
  def pre_build(token) do
    show_drafts? = Application.get_env(:site, :show_drafts, false)

    posts =
      token.posts
      |> Enum.reject(&(&1[:draft] == true and not show_drafts?))
      |> Enum.map(&tweak/1)

    {:ok, %{token | posts: posts}}
  end

  defp tweak(post) do
    slug = post[:slug] || slug_from_file(post.file)
    body = post.body |> Site.Doodle.expand() |> Site.Emoji.expand()

    post
    |> Map.put(:slug, slug)
    |> Map.put(:permalink, "/post/#{slug}")
    |> Map.put(:tags, List.wrap(post[:tags]) |> Enum.map(&to_string/1))
    |> Map.put(:reading_minutes, reading_minutes(post.body))
    |> Map.put(:body, body)
    |> Map.put(:renderer, fn assigns ->
      Tableau.Converter.convert(body, converter: assigns.page[:converter], ext: post.ext)
    end)
  end

  @doc false
  def slug_from_file(file) do
    file
    |> Path.basename()
    |> Path.rootname()
    |> String.replace(~r/^\d{4}-?\d{2}-?\d{2}-/, "")
  end

  defp reading_minutes(body) do
    words = body |> String.split(~r/\s+/, trim: true) |> length()
    max(1, round(words / @words_per_minute))
  end
end
