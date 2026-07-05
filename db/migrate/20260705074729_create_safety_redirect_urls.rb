class CreateSafetyRedirectUrls < ActiveRecord::Migration[6.1]
  def change
    create_table :safety_redirect_urls do |t|
      t.string :domain
      t.string :target_id

      t.timestamps
    end
  end
end
