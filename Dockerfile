# Use official Ruby image
FROM ruby:3.3.0

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update -qq && \
    apt-get install -y build-essential libpq-dev nodejs yarn && \
    rm -rf /var/lib/apt/lists/*

# Install gems
COPY Gemfile Gemfile.lock ./
RUN gem install bundler && bundle install --jobs 4

# Copy Rails app
COPY . ./

# Precompile assets for production
RUN bundle exec rails assets:precompile

# Expose port
EXPOSE 3000

# Start Puma server
CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
