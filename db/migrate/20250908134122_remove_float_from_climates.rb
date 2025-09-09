class RemoveFloatFromClimates < ActiveRecord::Migration[7.0]
  def change
    remove_column :climates, :float, :string
  end
end
