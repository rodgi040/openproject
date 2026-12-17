# frozen_string_literal: true

require "#{File.dirname(__FILE__)}/../../spec_helper"

# OP#4463: Wer das ADA-Dashboard sieht.
RSpec.describe Flightplan::DashboardAccess do
  it "allows admins" do
    expect(described_class.allowed?(create(:admin))).to be(true)
  end

  it "allows a user with the global permission view_flightplan_dashboard" do
    expect(described_class.allowed?(create(:user, global_permissions: [:view_flightplan_dashboard]))).to be(true)
  end

  it "denies a user with project rights only" do
    project = create(:project)
    user = create(:user, member_with_permissions: { project => %i[view_work_packages] })
    expect(described_class.allowed?(user)).to be(false)
  end

  it "denies a user whose global role lacks the permission" do
    expect(described_class.allowed?(create(:user, global_permissions: [:view_user_email]))).to be(false)
  end

  it "denies anonymous and nil" do
    expect(described_class.allowed?(User.anonymous)).to be(false)
    expect(described_class.allowed?(nil)).to be(false)
  end

  it "registers the permission as global and login-only" do
    permission = OpenProject::AccessControl.permission(:view_flightplan_dashboard)
    expect(permission).to be_present
    expect(permission.permissible_on).to eq([:global])
    expect(permission.require_loggedin?).to be(true)
    expect(permission.controller_actions).to be_empty
  end
end
