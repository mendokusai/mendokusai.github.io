defmodule Site.Emoji do
  @moduledoc """
  Slack-style custom emoji in posts.

  `:dynotime:` becomes `<img class="emoji">` when `extra/images/emoji/dynotime.*`
  exists (png, gif, webp, jpg or svg). A line with nothing but emoji on it gets
  the big "jumbo" size, like Slack. Names without an image are left alone, so
  MDEx's `shortcodes` extension can turn standard ones (`:tada:`) into Unicode.

  Code is never touched: fenced blocks and `inline code` pass through as written.
  """

  @dir "extra/images/emoji"
  @exts ~w(.png .gif .webp .jpg .jpeg .svg)

  # Code first (kept as-is), then :name:. A name needs a letter, so times like
  # 12:30:45 never match, and can't touch another colon or word character.
  @pattern ~r"(?ms)(^(`{3,}|~{3,})[^\n]*\n.*?^\2[^\n]*$)|(`+)[^`].*?\3|(?<![\w:/]):([a-z0-9_+-]*[a-z][a-z0-9_+-]*):(?![\w:])"

  @jumbo ~r/^[ \t]*(?:<img class="emoji" [^>]*>[ \t]*)+$/m

  def expand(body) do
    images = images()

    body
    |> then(&Regex.replace(@pattern, &1, fn whole, _, _, _, name -> swap(whole, name, images) end))
    |> then(&Regex.replace(@jumbo, &1, fn line -> String.replace(line, ~s(class="emoji"), ~s(class="emoji emoji--jumbo")) end))
  end

  defp swap(whole, "", _images), do: whole

  defp swap(whole, name, images) do
    case Map.fetch(images, name) do
      {:ok, file} ->
        ~s(<img class="emoji" src="/images/emoji/#{file}" alt="#{name}" title=":#{name}:">)

      :error ->
        whole
    end
  end

  # name => filename, e.g. %{"dynotime" => "dynotime.png"}
  defp images do
    case File.ls(@dir) do
      {:ok, files} ->
        for file <- files,
            String.downcase(Path.extname(file)) in @exts,
            into: %{},
            do: {Path.rootname(file), file}

      {:error, _} ->
        %{}
    end
  end
end
