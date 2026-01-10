FROM ruby:3.3.10

RUN apt-get update -qq && \
    apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    postgresql-client \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./

RUN gem install bundler -v 2.4.22

RUN bundle lock --add-platform x86_64-linux && \
    bundle lock --add-platform aarch64-linux && \
    bundle install

COPY . .

EXPOSE 3000

CMD ["/bin/bash"]
