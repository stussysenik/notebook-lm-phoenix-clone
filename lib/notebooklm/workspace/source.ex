defmodule Notebooklm.Workspace.Source do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  schema "sources" do
    field :title, :string
    field :kind, :string, default: "text"
    field :content, :string
    belongs_to :notebook, Notebooklm.Workspace.Notebook
    timestamps(type: :utc_datetime)
  end

  def changeset(source, attrs) do
    source
    |> cast(attrs, [:title, :kind, :content, :notebook_id])
    |> validate_required([:title, :kind, :content, :notebook_id])
    |> validate_length(:title, min: 1, max: 120)
    |> validate_length(:content, min: 1, max: 20_000)
    |> validate_inclusion(:kind, ["text", "url", "note"])
  end
end
