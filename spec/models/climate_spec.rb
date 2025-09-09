require 'rails_helper'

RSpec.describe Climate, type: :model do
  it "requires the presence of a zip_code" do
    expect(Climate.new).not_to be_valid
  end
end
