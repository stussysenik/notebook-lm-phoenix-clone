defmodule NotebooklmWeb.PageController do
  use NotebooklmWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
