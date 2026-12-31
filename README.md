# Restaurant reviews

Use Ruby 3.3.14, Bundler 2.5.22 and SQLite. Install Node.js for the Sprockets asset pipeline. Bundler supplies Bootstrap styles and Font Awesome.

## Local setup

Run the following in a fresh local checkout. The seed task adds sample restaurants.

```sh
bundle install
bin/rails db:prepare
bin/rails server
```

Visit [/restaurants](http://localhost:3000/restaurants) to view the list.

## Verification

```sh
RAILS_ENV=test bin/rails db:prepare
bin/rails test
RAILS_ENV=production SECRET_KEY_BASE_DUMMY=1 bin/rails assets:precompile
```

The included tests exercise the restaurant list and detail pages, review associations and asset serving. The original RSpec exercise lives in the separate `spec` submodule. With access to that repository, run `git submodule update --init spec` and `bundle exec rspec`.

The application retains its Rails 5.2 configuration defaults on Rails 8.1. Use a real secret key for production. The temporary key above is only for the local asset build.
