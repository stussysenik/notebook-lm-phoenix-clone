defmodule NotebooklmWeb.Router do
  use NotebooklmWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {NotebooklmWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", NotebooklmWeb do
    pipe_through :browser

    live "/", NotebookLive.Index, :index
    live "/notebooks/:id", NotebookLive.Show, :show
  end

  if Application.compile_env(:notebooklm, :dev_routes) do
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser
      live_dashboard "/dashboard", metrics: NotebooklmWeb.Telemetry
    end
  end
end
