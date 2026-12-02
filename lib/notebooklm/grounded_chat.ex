defmodule Notebooklm.GroundedChat do
  @moduledoc false

  alias Notebooklm.Workspace

  def ask(notebook, question) when is_binary(question) do
    sources = Workspace.list_sources(notebook.id)
    answer = answer(question, sources)

    {:ok, _user} =
      Workspace.create_message(notebook, %{
        "role" => "user",
        "content" => question,
        "citations" => []
      })

    {:ok, assistant} =
      Workspace.create_message(notebook, %{
        "role" => "assistant",
        "content" => answer.content,
        "citations" => answer.citations
      })

    {:ok, assistant}
  end

  def answer(question, sources) do
    terms =
      question
      |> String.downcase()
      |> String.replace(~r/[^a-z0-9\s]/, " ")
      |> String.split(~r/\s+/, trim: true)
      |> Enum.reject(&(String.length(&1) < 3))
      |> Enum.uniq()

    scored =
      sources
      |> Enum.map(fn source ->
        text = String.downcase(source.title <> " " <> source.content)
        score = Enum.count(terms, &String.contains?(text, &1))
        {score, source}
      end)
      |> Enum.filter(fn {score, _} -> score > 0 end)
      |> Enum.sort_by(fn {score, _} -> -score end)
      |> Enum.take(3)

    case scored do
      [] ->
        %{
          content:
            "i could not find that in your sources. add a source with relevant details, then ask again.",
          citations: []
        }

      matches ->
        citations = Enum.map(matches, fn {_score, source} -> source.title end)

        excerpt =
          matches
          |> Enum.map(fn {_score, source} -> snippet(source.content, terms) end)
          |> Enum.reject(&(&1 == ""))
          |> Enum.join(" ")

        %{
          content: "based on your sources: #{excerpt}",
          citations: citations
        }
    end
  end

  defp snippet(content, terms) do
    sentences =
      content
      |> String.replace(~r/\s+/, " ")
      |> String.split(~r/(?<=[.!?])\s+/, trim: true)

    chosen =
      Enum.find(sentences, List.first(sentences) || "", fn sentence ->
        down = String.downcase(sentence)
        Enum.any?(terms, &String.contains?(down, &1))
      end)

    chosen
    |> String.slice(0, 220)
    |> String.trim()
  end
end
