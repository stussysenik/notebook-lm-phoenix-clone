defmodule Notebooklm.Workspace.Notebook do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  schema "notebooks" do
    field :title, :string
    has_many :sources, Notebooklm.Workspace.Source
    has_many :notes, Notebooklm.Workspace.Note
    has_many :messages, Notebooklm.Workspace.Message
    timestamps(type: :utc_datetime)
  end

  def changeset(notebook, attrs) do
    notebook
    |> cast(attrs, [:title])
    |> validate_required([:title])
    |> validate_length(:title, min: 1, max: 80)
  end
end
