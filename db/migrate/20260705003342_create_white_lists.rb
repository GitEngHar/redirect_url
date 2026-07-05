class CreateWhiteLists < ActiveRecord::Migration[6.1]
  def change
    create_table :white_lists do |t|
      t.domain :content, null: false, unique: true
      t.schema :content, default: 'https', null: false
      t.enabled :boolean, default: false, null: false

      t.timestamps
    end
  end
end
