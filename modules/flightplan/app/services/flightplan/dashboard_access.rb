# frozen_string_literal: true

module Flightplan
  # OP#4463: Wer das ADA-Dashboard auf / sieht (Aufmerksamkeit, Übersicht, Laufend, Betrieb, Board, Rückfragen): Admins und
  # Konten mit der globalen Berechtigung view_flightplan_dashboard (für das Abnahme-Konto pruefer ohne Admin-Recht).
  # Die Daten filtern schon nach WorkPackage.visible/Project.visible. Chat, Freigaben, Arbeitsliste, Ergebnis zur Abnahme,
  # Schatten-Messung und Board-Aktionen bleiben Admin.
  module DashboardAccess
    PERMISSION = :view_flightplan_dashboard

    module_function

    def allowed?(user)
      return false unless user&.logged?

      user.admin? || user.allowed_globally?(PERMISSION)
    end
  end
end
