defmodule Notebooklm.Workspace do
  @moduledoc false
  import Ecto.Query, warn: false

  alias Notebooklm.Repo
  alias Notebooklm.Workspace.{Message, Note, Notebook, Source}

  def list_notebooks do
    Notebook
    |> order_by(desc: :inserted_at)
    |> Repo.all()
  end

  def get_notebook!(id), do: Repo.get!(Notebook, id)

  def get_notebook_with_details!(id) do
    Notebook
    |> Repo.get!(id)
    |> Repo.preload(sources: sources_query(), notes: notes_query(), messages: messages_query())
  end

  def change_notebook(notebook \\ %Notebook{}, attrs \\ %{}) do
    Notebook.changeset(notebook, attrs)
  end

  def create_notebook(attrs) do
    %Notebook{}
    |> Notebook.changeset(attrs)
    |> Repo.insert()
  end

  def change_source(source \\ %Source{}, attrs \\ %{}) do
    Source.changeset(source, attrs)
  end

  def create_source(notebook, attrs) do
    %Source{}
    |> Source.changeset(Map.put(attrs, "notebook_id", notebook.id))
    |> Repo.insert()
  end

  def list_sources(notebook_id) do
    Source
    |> where([s], s.notebook_id == ^notebook_id)
    |> order_by(desc: :inserted_at)
    |> Repo.all()
  end

  def change_note(note \\ %Note{}, attrs \\ %{}) do
    Note.changeset(note, attrs)
  end

  def create_note(notebook, attrs) do
    %Note{}
    |> Note.changeset(Map.put(attrs, "notebook_id", notebook.id))
    |> Repo.insert()
  end

  def list_notes(notebook_id) do
    Note
    |> where([n], n.notebook_id == ^notebook_id)
    |> order_by(desc: :inserted_at)
    |> Repo.all()
  end

  def change_message(message \\ %Message{}, attrs \\ %{}) do
    Message.changeset(message, attrs)
  end

  def create_message(notebook, attrs) do
    %Message{}
    |> Message.changeset(Map.put(attrs, "notebook_id", notebook.id))
    |> Repo.insert()
  end

  def list_messages(notebook_id) do
    Message
    |> where([m], m.notebook_id == ^notebook_id)
    |> order_by(asc: :inserted_at)
    |> Repo.all()
  end

  defp sources_query, do: from(s in Source, order_by: [desc: s.inserted_at])
  defp notes_query, do: from(n in Note, order_by: [desc: n.inserted_at])
  defp messages_query, do: from(m in Message, order_by: [asc: m.inserted_at])
end
