defmodule Notebooklm.Workspace.Message do
  @moduledoc false
  use Ecto.Schema
  import Ecto.Changeset

  schema "messages" do
    field :role, :string
    field :content, :string
    field :citations, {:array, :string}, default: []
    belongs_to :notebook, Notebooklm.Workspace.Notebook
    timestamps(type: :utc_datetime)
  end

  def changeset(message, attrs) do
    message
    |> cast(attrs, [:role, :content, :citations, :notebook_id])
    |> validate_required([:role, :content, :notebook_id])
    |> validate_inclusion(:role, ["user", "assistant"])
    |> validate_length(:content, min: 1, max: 8_000)
  end
end
