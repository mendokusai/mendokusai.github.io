defmodule Site.Doodle do
  @moduledoc ~S"""
  reMarkable doodles in posts.

  On a line of its own:

      {% doodle cat-on-keyboard.svg margin "A cat, allegedly" %}

  * file: lives in `extra/doodles/`. SVGs are inlined so their strokes can
    draw themselves in; PNG/JPG/WebP fall back to an `<img>`.
  * placement: `margin` (default, sits beside the paragraph that follows it),
    `inline` (small float), or `wide` (full column width).
  * caption: optional, double-quoted.

  Doodles sit on a white paper card, exactly as drawn.
  """

  @dir "extra/doodles"
  @pattern ~r/^[ \t]*\{%\s*doodle\s+(\S+)(?:\s+(margin|inline|wide))?(?:\s+"([^"]*)")?\s*%\}[ \t]*$/m

  def expand(body) do
    Regex.replace(@pattern, body, fn _, file, placement, caption ->
      render(file, blank_to(placement, "margin"), caption)
    end)
  end

  defp render(file, placement, caption) do
    path = Path.join(@dir, file)

    unless File.exists?(path) do
      raise "Doodle not found: #{path}"
    end

    art =
      case Path.extname(file) |> String.downcase() do
        ".svg" -> path |> File.read!() |> clean_svg(caption)
        _ -> ~s(<img src="/doodles/#{file}" alt="#{escape(caption)}" loading="lazy">)
      end

    caption_html =
      if caption != "", do: ~s(<figcaption>#{escape(caption)}</figcaption>), else: ""

    # Blank lines around the HTML block keep MDEx from wrapping it in a <p>.
    """

    <figure class="doodle doodle--#{placement}" data-doodle><div class="doodle__paper">#{art}</div>#{caption_html}</figure>

    """
  end

  defp clean_svg(svg, caption) do
    svg
    |> String.replace(~r/<\?xml.*?\?>/s, "")
    |> String.replace(~r/<!DOCTYPE.*?>/s, "")
    |> String.replace(~r/<!--.*?-->/s, "")
    |> String.replace(~r/<svg\b/, ~s(<svg role="img" aria-label="#{escape(caption)}"),
      global: false
    )
    |> String.replace(~r/\n\s*\n/, "\n")
    |> String.trim()
  end

  defp blank_to("", default), do: default
  defp blank_to(value, _), do: value

  defp escape(text), do: text |> Phoenix.HTML.html_escape() |> Phoenix.HTML.safe_to_string()
end
