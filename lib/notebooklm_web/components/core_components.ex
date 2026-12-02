defmodule NotebooklmWeb.CoreComponents do
  @moduledoc false
  use Phoenix.Component
  use Gettext, backend: NotebooklmWeb.Gettext

  alias Phoenix.LiveView.JS

  attr :id, :string, doc: "the optional id of flash container"
  attr :flash, :map, default: %{}, doc: "the map of flash messages to display"
  attr :title, :string, default: nil
  attr :kind, :atom, values: [:info, :error], doc: "used for styling and flash lookup"
  attr :rest, :global, doc: "the arbitrary HTML attributes to add to the flash container"
  slot :inner_block, doc: "the optional inner block that renders the flash message"

  def flash(assigns) do
    assigns = assign_new(assigns, :id, fn -> "flash-#{assigns.kind}" end)

    ~H"""
    <div
      :if={msg = render_slot(@inner_block) || Phoenix.Flash.get(@flash, @kind)}
      id={@id}
      phx-click={JS.push("lv:clear-flash", value: %{key: @kind}) |> hide("##{@id}")}
      role="alert"
      class={["flash", @kind == :info && "flash-info", @kind == :error && "flash-error"]}
      {@rest}
    >
      <div class="flash-body">
        <p :if={@title} class="flash-title">{@title}</p>
        <p class="flash-msg">{msg}</p>
      </div>
      <button type="button" class="flash-close" aria-label={gettext("close")}>close</button>
    </div>
    """
  end

  attr :id, :any, default: nil
  attr :name, :any, default: nil
  attr :value, :any, default: nil
  attr :errors, :list, default: []
  attr :field, Phoenix.HTML.FormField, default: nil
  attr :type, :string, default: "text"
  attr :label, :string, default: nil
  attr :class, :string, default: nil

  attr :rest, :global,
    include:
      ~w(autocomplete maxlength minlength pattern placeholder readonly required rows size step)

  def input(%{field: %Phoenix.HTML.FormField{} = field} = assigns) do
    assigns
    |> assign(:field, nil)
    |> assign(:errors, Enum.map(field.errors, &translate_error(&1)))
    |> assign_new(:id, fn -> field.id end)
    |> assign_new(:name, fn -> field.name end)
    |> assign_new(:value, fn -> field.value end)
    |> input()
  end

  def input(%{type: "textarea"} = assigns) do
    ~H"""
    <label class={["field", @class]}>
      <span :if={@label} class="field-label">{@label}</span>
      <textarea id={@id} name={@name} class={["input", @errors != [] && "input-error"]} {@rest}>{Phoenix.HTML.Form.normalize_value("textarea", @value)}</textarea>
      <p :for={msg <- @errors} class="field-error">{msg}</p>
    </label>
    """
  end

  def input(assigns) do
    ~H"""
    <label class={["field", @class]}>
      <span :if={@label} class="field-label">{@label}</span>
      <input
        type={@type}
        id={@id}
        name={@name}
        value={Phoenix.HTML.Form.normalize_value(@type, @value)}
        class={["input", @errors != [] && "input-error"]}
        {@rest}
      />
      <p :for={msg <- @errors} class="field-error">{msg}</p>
    </label>
    """
  end

  attr :class, :string, default: nil
  attr :rest, :global
  slot :inner_block, required: true

  def button(assigns) do
    ~H"""
    <button class={["btn", @class]} {@rest}>{render_slot(@inner_block)}</button>
    """
  end

  attr :name, :string, required: true
  attr :class, :string, default: "icon"

  def icon(%{name: "hero-" <> _} = assigns) do
    ~H"""
    <span class={[@name, @class]} aria-hidden="true" />
    """
  end

  def show(js \\ %JS{}, selector) do
    JS.show(js,
      to: selector,
      time: 200,
      transition: {"transition-opacity ease-out duration-200", "opacity-0", "opacity-100"}
    )
  end

  def hide(js \\ %JS{}, selector) do
    JS.hide(js,
      to: selector,
      time: 120,
      transition: {"transition-opacity ease-in duration-120", "opacity-100", "opacity-0"}
    )
  end

  def translate_error({msg, opts}) do
    if count = opts[:count] do
      Gettext.dngettext(NotebooklmWeb.Gettext, "errors", msg, msg, count, opts)
    else
      Gettext.dgettext(NotebooklmWeb.Gettext, "errors", msg, opts)
    end
  end

  def translate_errors(errors, field) when is_list(errors) do
    for {^field, {msg, opts}} <- errors, do: translate_error({msg, opts})
  end
end
