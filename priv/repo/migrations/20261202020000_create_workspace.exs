defmodule Notebooklm.Repo.Migrations.CreateWorkspace do
  use Ecto.Migration

  def change do
    create table(:notebooks) do
      add :title, :string, null: false
      timestamps(type: :utc_datetime)
    end

    create table(:sources) do
      add :title, :string, null: false
      add :kind, :string, null: false, default: "text"
      add :content, :text, null: false
      add :notebook_id, references(:notebooks, on_delete: :delete_all), null: false
      timestamps(type: :utc_datetime)
    end

    create index(:sources, [:notebook_id])

    create table(:notes) do
      add :content, :text, null: false
      add :notebook_id, references(:notebooks, on_delete: :delete_all), null: false
      timestamps(type: :utc_datetime)
    end

    create index(:notes, [:notebook_id])

    create table(:messages) do
      add :role, :string, null: false
      add :content, :text, null: false
      add :citations, {:array, :string}, null: false, default: []
      add :notebook_id, references(:notebooks, on_delete: :delete_all), null: false
      timestamps(type: :utc_datetime)
    end

    create index(:messages, [:notebook_id])
  end
end
