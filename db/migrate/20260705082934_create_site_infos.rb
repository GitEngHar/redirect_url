class CreateSiteInfos < ActiveRecord::Migration[6.1]
  def change
    create_table :site_infos do |t|
      t.string :name
      t.string :index_url

      t.timestamps
    end
  end
end

# class AddSiteInfoIdToSafetyRefirectUrls < ActiveRecord::Migration[6.1]
  #   def change
  #     add_reference :safety_redirect_urls, :site_info, foreign_key: true, null: false
  #   end
  # end