defmodule Notebooklm.Workspace.Note do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  schema "notes" do
    field :content, :string
    belongs_to :notebook, Notebooklm.Workspace.Notebook
    timestamps(type: :utc_datetime)
  end

  def changeset(note, attrs) do
    note
    |> cast(attrs, [:content, :notebook_id])
    |> validate_required([:content, :notebook_id])
    |> validate_length(:content, min: 1, max: 4_000)
  end
end
