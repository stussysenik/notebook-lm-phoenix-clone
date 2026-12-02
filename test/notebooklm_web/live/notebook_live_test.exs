defmodule NotebooklmWeb.NotebookLiveTest do
  use NotebooklmWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  alias Notebooklm.Workspace

  test "creates notebook from index", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    assert view
           |> form("#notebook-form", notebook: %{title: "product research"})
           |> render_submit() =~ ""

    assert {path, _flash} = assert_redirect(view)
    assert path =~ "/notebooks/"
  end

  test "workspace adds source, asks question, saves note", %{conn: conn} do
    {:ok, notebook} = Workspace.create_notebook(%{"title" => "demo"})

    {:ok, view, _html} = live(conn, ~p"/notebooks/#{notebook}")

    view
    |> form("#source-form",
      source: %{title: "brief", kind: "text", content: "Phoenix LiveView enables realtime UI."}
    )
    |> render_submit()

    assert render(view) =~ "Phoenix LiveView enables realtime UI"

    view
    |> form("#chat-form", message: %{content: "what enables realtime ui?"})
    |> render_submit()

    assert render(view) =~ "based on your sources"
    assert render(view) =~ "brief"

    view
    |> form("#note-form", note: %{content: "use liveview for realtime"})
    |> render_submit()

    assert render(view) =~ "use liveview for realtime"
  end
end
