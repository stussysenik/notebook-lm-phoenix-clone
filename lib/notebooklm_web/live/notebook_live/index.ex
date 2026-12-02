defmodule NotebooklmWeb.NotebookLive.Index do
  use NotebooklmWeb, :live_view
  alias Notebooklm.Workspace
  @impl true
  def mount(_params, _session, socket) do
    {:ok, assign(socket, page_title: "notebooks", notebooks: Workspace.list_notebooks(), form: to_form(Workspace.change_notebook()))}
  end
  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <.form for={@form} id="notebook-form" phx-submit="save">
        <.input field={@form[:title]} type="text" label="title" />
        <button type="submit">create</button>
      </.form>
    </Layouts.app>
    """
  end
end
