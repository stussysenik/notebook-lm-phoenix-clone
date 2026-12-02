defmodule NotebooklmWeb.Layouts do
  @moduledoc false
  use NotebooklmWeb, :html

  embed_templates "layouts/*"

  attr :flash, :map, required: true
  attr :current_scope, :map, default: nil
  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <div class="app-shell">
      <header class="topbar">
        <a href="/" class="brand">
          <span class="brand-mark" aria-hidden="true">nl</span>
          <span class="brand-name">notebooklm</span>
        </a>
        <div class="topbar-actions">
          <span class="meta">constrained · local</span>
          <.theme_toggle />
        </div>
      </header>
      <main class="app-main">
        {render_slot(@inner_block)}
      </main>
      <.flash_group flash={@flash} />
    </div>
    """
  end

  attr :flash, :map, required: true
  attr :id, :string, default: "flash-group"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite" class="flash-group">
      <.flash kind={:info} flash={@flash} />
      <.flash kind={:error} flash={@flash} />
      <.flash
        id="client-error"
        kind={:error}
        title={gettext("connection lost")}
        phx-disconnected={show(".phx-client-error #client-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("attempting to reconnect")}
      </.flash>
      <.flash
        id="server-error"
        kind={:error}
        title={gettext("something went wrong")}
        phx-disconnected={show(".phx-server-error #server-error") |> JS.remove_attribute("hidden")}
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("attempting to reconnect")}
      </.flash>
    </div>
    """
  end

  def theme_toggle(assigns) do
    ~H"""
    <div class="theme-toggle" role="group" aria-label="theme">
      <button type="button" phx-click={JS.dispatch("phx:set-theme")} data-phx-theme="system">
        system
      </button>
      <button type="button" phx-click={JS.dispatch("phx:set-theme")} data-phx-theme="light">
        light
      </button>
      <button type="button" phx-click={JS.dispatch("phx:set-theme")} data-phx-theme="dark">
        dark
      </button>
    </div>
    """
  end
end
