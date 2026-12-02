defmodule NotebooklmWeb.PageControllerTest do
  use NotebooklmWeb.ConnCase, async: true

  test "GET / renders notebooks page", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "your notebooks"
  end
end
