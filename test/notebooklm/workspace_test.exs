defmodule Notebooklm.WorkspaceTest do
  use Notebooklm.DataCase, async: true

  alias Notebooklm.{GroundedChat, Workspace}

  test "create notebook, source, note, and grounded answer" do
    assert {:ok, notebook} = Workspace.create_notebook(%{"title" => "research"})

    assert {:ok, _source} =
             Workspace.create_source(notebook, %{
               "title" => "doc",
               "kind" => "text",
               "content" => "Elixir runs on BEAM."
             })

    assert {:ok, _note} = Workspace.create_note(notebook, %{"content" => "remember BEAM"})

    answer = GroundedChat.answer("where does elixir run?", Workspace.list_sources(notebook.id))
    assert answer.content =~ "BEAM"
    assert answer.citations == ["doc"]
  end
end
