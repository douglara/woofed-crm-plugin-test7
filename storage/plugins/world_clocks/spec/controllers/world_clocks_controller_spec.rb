require 'rails_helper'

RSpec.describe 'Accounts::WorldClocksController', type: :request do
  let!(:account) { create(:account) }
  let(:user) { create(:user) }

  before { sign_in user }

  describe 'GET /accounts/:account_id/world_clocks' do
    it 'returns a successful response' do
      get "/accounts/#{account.id}/world_clocks"

      expect(response).to have_http_status(:success)
    end

    it 'displays the clocks page with timezone data' do
      get "/accounts/#{account.id}/world_clocks"

      expect(response.body).to include('America/Sao_Paulo')
      expect(response.body).to include('Australia/Brisbane')
      expect(response.body).to include('America/New_York')
    end

    it 'includes clock elements for all three cities' do
      get "/accounts/#{account.id}/world_clocks"

      expect(response.body).to include('clock-sao-paulo')
      expect(response.body).to include('clock-brisbane')
      expect(response.body).to include('clock-new-york')
    end

    it 'includes the JavaScript for live clock updates' do
      get "/accounts/#{account.id}/world_clocks"

      expect(response.body).to include('setInterval')
      expect(response.body).to include('updateClocks')
    end
  end
end
