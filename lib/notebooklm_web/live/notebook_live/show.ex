defmodule NotebooklmWeb.NotebookLive.Show do
  use NotebooklmWeb, :live_view

  alias Notebooklm.{GroundedChat, Workspace}

  @impl true
  def mount(%{"id" => id}, _session, socket) do
    notebook = Workspace.get_notebook_with_details!(id)

    {:ok,
     socket
     |> assign(:page_title, notebook.title)
     |> assign(:notebook, notebook)
     |> assign(:sources, notebook.sources)
     |> assign(:notes, notebook.notes)
     |> assign(:messages, notebook.messages)
     |> assign(:source_form, to_form(Workspace.change_source()))
     |> assign(:note_form, to_form(Workspace.change_note()))
     |> assign(
       :chat_form,
       to_form(Workspace.change_message(%Workspace.Message{}, %{"content" => ""}))
     )}
  end

  @impl true
  def handle_event("validate_source", %{"source" => params}, socket) do
    changeset =
      Workspace.change_source(%Workspace.Source{}, params) |> Map.put(:action, :validate)

    {:noreply, assign(socket, :source_form, to_form(changeset))}
  end

  def handle_event("save_source", %{"source" => params}, socket) do
    case Workspace.create_source(socket.assigns.notebook, params) do
      {:ok, _source} ->
        {:noreply,
         socket
         |> refresh_workspace()
         |> assign(:source_form, to_form(Workspace.change_source()))
         |> put_flash(:info, "source added")}

      {:error, changeset} ->
        {:noreply, assign(socket, :source_form, to_form(changeset))}
    end
  end

  def handle_event("validate_note", %{"note" => params}, socket) do
    changeset = Workspace.change_note(%Workspace.Note{}, params) |> Map.put(:action, :validate)
    {:noreply, assign(socket, :note_form, to_form(changeset))}
  end

  def handle_event("save_note", %{"note" => params}, socket) do
    case Workspace.create_note(socket.assigns.notebook, params) do
      {:ok, _note} ->
        {:noreply,
         socket
         |> refresh_workspace()
         |> assign(:note_form, to_form(Workspace.change_note()))
         |> put_flash(:info, "note saved")}

      {:error, changeset} ->
        {:noreply, assign(socket, :note_form, to_form(changeset))}
    end
  end

  def handle_event("validate_chat", %{"message" => params}, socket) do
    changeset =
      Workspace.change_message(%Workspace.Message{}, params) |> Map.put(:action, :validate)

    {:noreply, assign(socket, :chat_form, to_form(changeset))}
  end

  def handle_event("ask", %{"message" => %{"content" => content}}, socket) do
    content = String.trim(content || "")

    if content == "" do
      changeset =
        %Workspace.Message{}
        |> Workspace.change_message(%{"content" => ""})
        |> Map.put(:action, :validate)

      {:noreply, assign(socket, :chat_form, to_form(changeset))}
    else
      {:ok, _assistant} = GroundedChat.ask(socket.assigns.notebook, content)

      {:noreply,
       socket
       |> refresh_workspace()
       |> assign(
         :chat_form,
         to_form(Workspace.change_message(%Workspace.Message{}, %{"content" => ""}))
       )}
    end
  end

  defp refresh_workspace(socket) do
    notebook = Workspace.get_notebook_with_details!(socket.assigns.notebook.id)

    socket
    |> assign(:notebook, notebook)
    |> assign(:sources, notebook.sources)
    |> assign(:notes, notebook.notes)
    |> assign(:messages, notebook.messages)
  end

  @impl true
  def render(assigns) do
    ~H"""
    <Layouts.app flash={@flash}>
      <div class="page">
        <div class="page-head">
          <div>
            <p class="eyebrow">workspace</p>
            <h1>{@notebook.title}</h1>
            <p class="lead">add sources, ask grounded questions, and capture notes.</p>
          </div>
          <.link navigate={~p"/"} class="btn btn-quiet">all notebooks</.link>
        </div>

        <div class="workspace">
          <section class="pane">
            <div class="pane-head">
              <h3>sources</h3>
              <span class="meta">{length(@sources)}</span>
            </div>
            <div class="pane-body">
              <div :if={@sources == []} class="empty">
                no sources yet. add text the assistant can cite.
              </div>
              <article :for={source <- @sources} class="source-item">
                <p class="source-kind">{source.kind}</p>
                <p class="source-title">{source.title}</p>
                <p class="source-content">{String.slice(source.content, 0, 180)}</p>
              </article>
            </div>
            <div class="pane-footer">
              <.form
                for={@source_form}
                id="source-form"
                phx-change="validate_source"
                phx-submit="save_source"
                class="stack"
              >
                <.input
                  field={@source_form[:title]}
                  label="source title"
                  placeholder="interview notes"
                  required
                />
                <input type="hidden" name={@source_form[:kind].name} value="text" />
                <.input
                  field={@source_form[:content]}
                  type="textarea"
                  label="content"
                  placeholder="paste source text"
                  required
                />
                <.button class="btn-primary" type="submit">add source</.button>
              </.form>
            </div>
          </section>

          <section class="pane">
            <div class="pane-head">
              <h3>chat</h3>
              <span class="meta">grounded extractive</span>
            </div>
            <div class="pane-body" id="messages">
              <div :if={@messages == []} class="empty">ask a question after adding sources.</div>
              <article
                :for={message <- @messages}
                class={["message", message.role == "user" && "message-user"]}
              >
                <p class="message-role">{message.role}</p>
                <p class="message-content">{message.content}</p>
                <div :if={message.citations != []} class="citations">
                  <span :for={citation <- message.citations} class="citation">{citation}</span>
                </div>
              </article>
            </div>
            <div class="pane-footer">
              <.form
                for={@chat_form}
                id="chat-form"
                phx-change="validate_chat"
                phx-submit="ask"
                class="stack"
              >
                <.input
                  field={@chat_form[:content]}
                  type="textarea"
                  label="ask"
                  placeholder="what are the key points?"
                  required
                />
                <.button class="btn-primary" type="submit">ask</.button>
              </.form>
            </div>
          </section>

          <section class="pane pane-notes">
            <div class="pane-head">
              <h3>studio notes</h3>
              <span class="meta">{length(@notes)}</span>
            </div>
            <div class="pane-body">
              <div :if={@notes == []} class="empty">save useful answers or your own notes here.</div>
              <article :for={note <- @notes} class="note-item">
                <p class="note-meta">note</p>
                <p class="note-content">{note.content}</p>
              </article>
            </div>
            <div class="pane-footer">
              <.form
                for={@note_form}
                id="note-form"
                phx-change="validate_note"
                phx-submit="save_note"
                class="stack"
              >
                <.input
                  field={@note_form[:content]}
                  type="textarea"
                  label="note"
                  placeholder="capture a takeaway"
                  required
                />
                <.button class="btn-primary" type="submit">save note</.button>
              </.form>
            </div>
          </section>
        </div>
      </div>
    </Layouts.app>
    """
  end
end
