defmodule Mix.Tasks.Post.New do
  @shortdoc "Creates a draft post in _posts/"
  @moduledoc """
  Creates a draft post with today's date and the frontmatter filled in.

      mix post.new "Cabbage Revolution"
      mix post.new "Cabbage Revolution" --tags elixir,meta

  Writes `_posts/YYYYMMDD-cabbage-revolution.md` (served at
  `/post/cabbage-revolution`) and refuses to overwrite an existing file.
  """
  use Mix.Task

  @impl Mix.Task
  def run(args) do
    {opts, words, _} = OptionParser.parse(args, strict: [tags: :string])

    title =
      case Enum.join(words, " ") |> String.trim() do
        "" -> Mix.raise(~s(Give the post a title: mix post.new "My Post"))
        title -> title
      end

    slug =
      title
      |> String.downcase()
      |> String.replace(~r/[^a-z0-9]+/u, "-")
      |> String.trim("-")

    if slug == "", do: Mix.raise("Couldn't make a URL slug from #{inspect(title)}")

    now = NaiveDateTime.local_now()
    stamp = Calendar.strftime(now, "%Y%m%d")
    path = Path.join("_posts", "#{stamp}-#{slug}.md")

    if File.exists?(path), do: Mix.raise("#{path} already exists")

    tags =
      (opts[:tags] || "")
      |> String.split(",", trim: true)
      |> Enum.map(&String.trim/1)
      |> Enum.join(", ")

    File.write!(path, """
    ---
    title: #{yaml_string(title)}
    date: #{Calendar.strftime(now, "%Y-%m-%d %H:%M")}
    tags: [#{tags}]
    summary:
    draft: true
    ---

    Write here. Delete `draft: true` when it's ready to publish.
    """)

    Mix.shell().info("Created #{path}\nPreview: http://localhost:4999/post/#{slug}")
  end

  # Quote the title only when YAML would otherwise misread it (a colon, a leading quote, etc.).
  defp yaml_string(title) do
    if title =~ ~r/[:#\[\]{}&*!|>'"%@`,]|^[-?\s]/ do
      ~s("#{String.replace(title, ~s("), ~s(\\"))}")
    else
      title
    end
  end
end
