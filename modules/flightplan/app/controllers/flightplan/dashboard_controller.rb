# frozen_string_literal: true

module Flightplan
  # OP#1721: Das ADA-Dashboard ist die Hauptseite (/). Die alte Adresse /flightplan/dashboard leitet dorthin um und behält
  # die Query-Parameter (bereich, board[…], rueckfragen). OP#4463: erlaubt für Admins und für Konten mit der globalen
  # Berechtigung view_flightplan_dashboard (Flightplan::DashboardAccess); anonym Login-Weiterleitung, sonst 403.
  class DashboardController < ApplicationController
    before_action :require_login
    before_action :require_dashboard_access
    no_authorization_required! :index

    layout "global"

    current_menu_item [:index] do
      :home
    end

    def index
      query = request.query_parameters
      redirect_to query.empty? ? root_path : root_path(query)
    end

    private

    def require_dashboard_access
      render_403 unless ::Flightplan::DashboardAccess.allowed?(User.current)
    end
  end
end
