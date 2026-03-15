require 'rails_helper'

RSpec.describe 'Sidebar patch (world_clocks plugin)' do
  let(:original) { Rails.root.join('app/views/layouts/shared/_sidebar.html.erb').read }

  before { Plugins::FilePatch.clear_registry! }
  after  { Plugins::FilePatch.clear_registry! }

  it 'adds the world clocks menu item before products' do
    load Rails.root.join('storage/plugins/world_clocks/app/views/layouts/shared/_sidebar.html.erb')
    result = Plugins::FilePatch.apply('app/views/layouts/shared/_sidebar.html.erb', original)

    expect(result).to include('account_world_clocks_path')
    expect(result).to include('plugins.world_clocks.title')
    expect(result).to include("icon: 'clock'")
  end

  it 'preserves the products menu item' do
    load Rails.root.join('storage/plugins/world_clocks/app/views/layouts/shared/_sidebar.html.erb')
    result = Plugins::FilePatch.apply('app/views/layouts/shared/_sidebar.html.erb', original)

    expect(result).to include('account_products_path(Current.account)')
  end

  it 'places the world clocks item before products' do
    load Rails.root.join('storage/plugins/world_clocks/app/views/layouts/shared/_sidebar.html.erb')
    result = Plugins::FilePatch.apply('app/views/layouts/shared/_sidebar.html.erb', original)

    clocks_pos = result.index('account_world_clocks_path')
    products_pos = result.index('account_products_path')

    expect(clocks_pos).to be < products_pos
  end

  it 'does not modify the original file' do
    original_content = Rails.root.join('app/views/layouts/shared/_sidebar.html.erb').read
    expect(original_content).not_to include('world_clocks')
  end
end
