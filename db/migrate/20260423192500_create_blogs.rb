class CreateBlogs < ActiveRecord::Migration[7.0]
  def change
    create_table :blogs do |t|
      t.string :title
      t.string :url
      t.string :image_url
      t.string :news_site
      t.text :summary
      t.datetime :published_at

      t.timestamps
    end
  end
end
