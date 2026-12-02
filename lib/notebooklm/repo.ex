defmodule Notebooklm.Repo do
  use Ecto.Repo,
    otp_app: :notebooklm,
    adapter: Ecto.Adapters.SQLite3
end
