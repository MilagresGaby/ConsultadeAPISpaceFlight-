# app/models/article.rb
class Article < ApplicationRecord
  validates :title, presence: true
end
