source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.3"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.0.8"

# Use sqlite3 as the database for Active Record
gem 'pg', '>= 0.18', '< 2.0'
gem 'rails_12factor', group: :production

# Use the Puma web server [https://github.com/puma/puma]
gem "puma", "~> 5.0"

gem "roo", "~> 2.10"
gem 'rubyzip', '~> 2.3'

gem 'httparty'

gem 'caxlsx', '~> 3.2.0'
gem 'prawn', '~> 2.4'
gem 'prawn-table', '~> 0.2'

# Gemfile
gem 'sidekiq-unique-jobs', '~> 8.0'

gem 'dotenv-rails'

#gem cors
gem 'rack-cors'

#https://github.com/CanCanCommunity/cancancan
gem 'cancancan'

# https://github.com/rubysherpas/paranoia
gem "paranoia", "~> 2.2"

gem 'rails-erd'
gem 'i18n'  # This includes Portuguese translations
# Paginação
gem 'kaminari'

gem 'axlsx'

gem 'with_advisory_lock', '~> 4.0.0'

# Faker for generating test data
gem 'faker'

gem 'sidekiq'
gem 'sidekiq-cron'
gem 'sinatra', require: false  # Necessário para o Sidekiq Web UI
gem 'redis'

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
# gem "jbuilder"

# Use Redis adapter to run Action Cable in production
# gem "redis", "~> 4.0"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ mingw mswin x64_mingw jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

gem 'whenever', require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
gem "image_processing", "~> 1.2"
gem "chunky_png", "~> 1.4"

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
# gem "rack-cors"

gem "byebug"

gem 'json', '~> 2.5', '>= 2.5.1'

gem 'aws-sdk-s3', require: false

# https://github.com/heartcombo/devise
gem 'devise'
gem 'devise-jwt'
gem 'jsonapi-serializer'

gem 'devise-two-factor'
gem 'rqrcode'
gem 'active_model_otp'

gem 'groupdate'

# API Documentation with Swagger/OpenAPI
gem 'rswag'

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri mingw x64_mingw ]
  
  # RSpec for testing
  gem 'rspec-rails'
  
  # Rswag for API documentation
  gem 'rswag-specs'
end

group :development do
  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  # gem "spring"
  gem 'letter_opener'
end
