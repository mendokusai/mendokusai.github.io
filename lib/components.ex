defmodule Site.Components do
  @moduledoc "Shared bits for layouts and pages."
  use Phoenix.Component

  @links [
    %{label: "email", href: "mailto:info@ryanpauley.com"},
    %{label: "github", href: "https://github.com/mendokusai"},
    %{label: "bluesky", href: "https://bsky.app/profile/ryanpauley.bsky.social"},
    %{label: "linkedin", href: "https://www.linkedin.com/in/ryanpauley5000"},
    %{label: "rss", href: "/feed.xml"},
    %{label: "the old site", href: "/2016/"}
  ]

  @nav [
    %{label: "Latest", href: "/"},
    %{label: "Manifesto", href: "/manifesto"},
    %{label: "Sightings", href: "/sightings"}
  ]

  def links, do: @links

  def date(%DateTime{} = dt), do: Calendar.strftime(dt, "%Y.%m.%d")
  def date(%Date{} = d), do: Calendar.strftime(d, "%Y.%m.%d")

  def date(string) when is_binary(string) do
    case Date.from_iso8601(string) do
      {:ok, d} -> date(d)
      _ -> string
    end
  end

  def iso(%DateTime{} = dt), do: DateTime.to_iso8601(dt)
  def iso(other), do: to_string(other)

  @doc "Tags sorted by post count (desc), then name."
  def sorted_tags(tags) do
    Enum.sort_by(tags, fn {tag, posts} -> {-length(posts), String.downcase(tag.tag)} end)
  end

  def tag_href(tags, name) do
    Enum.find_value(tags, "/tags", fn {tag, _} -> tag.tag == name && tag.permalink end)
  end

  attr(:current, :string, default: nil)

  def nav(assigns) do
    assigns = assign(assigns, :items, @nav)

    ~H"""
    <nav class="nav" aria-label="Main">
      <a
        :for={item <- @items}
        href={item.href}
        aria-current={if active?(@current, item.href), do: "page"}
      >{item.label}</a>
    </nav>
    """
  end

  defp active?(nil, _), do: false
  defp active?("/", "/"), do: true
  defp active?(_, "/"), do: false
  defp active?(current, href), do: String.starts_with?(current, href)

  def theme_toggle(assigns) do
    ~H"""
    <div class="theme-toggle" role="group" aria-label="Theme">
      <button type="button" data-set-theme="light" title="Light" aria-label="Light theme">☀️</button>
      <button type="button" data-set-theme="dark" title="Dark" aria-label="Dark theme">🌙</button>
      <button type="button" data-set-theme="obnoxious" title="Obnoxious" aria-label="Obnoxious theme">🗿</button>
    </div>
    """
  end

  attr(:tag, :string, default: "span")
  attr(:class, :string, default: "")

  def wordmark(assigns) do
    ~H"""
    <span class={"wordmark #{@class}"}>
      <span class="wordmark__text" data-text="mendokusai!">mendokusai!</span>
      <svg class="wordmark__tail" viewBox="0 0 400 60" aria-hidden="true" preserveAspectRatio="none">
        <path d="M398 2 C 330 40, 190 62, 4 56 C 170 46, 300 30, 398 2 Z" />
      </svg>
    </span>
    """
  end

  attr(:post, :map, required: true)
  attr(:tags, :any, required: true)

  def post_item(assigns) do
    ~H"""
    <li class="post-item">
      <a class="post-item__title" href={@post.permalink}>
        {@post.title}<span :if={@post[:draft]} class="draft-flag">draft</span>
      </a>
      <div class="meta">
        <time datetime={iso(@post.date)}>{date(@post.date)}</time>
        <span>{@post.reading_minutes} min</span>
        <span :for={t <- @post.tags}><a class="tag" href={tag_href(@tags, t)}>#{t}</a></span>
      </div>
      <p :if={@post[:summary]} class="post-item__summary">{@post.summary}</p>
    </li>
    """
  end
end
