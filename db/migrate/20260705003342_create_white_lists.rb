class CreateWhiteLists < ActiveRecord::Migration[6.1]
  def change
    create_table :white_lists do |t|
      t.string :domain, null: false
      t.string :schema, default: 'https', null: false
      t.boolean :enabled, default: false, null: false

      t.timestamps
    end
    add_index :white_lists, :domain, unique: true
  end
end
