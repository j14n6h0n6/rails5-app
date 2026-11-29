FROM ruby:2.7.8

# Bullseye (Debian 11) は EOL のため、security リポジトリを archive に切り替える
RUN sed -i \
      -e 's|http://deb.debian.org/debian-security|http://archive.debian.org/debian-security|g' \
      -e 's|http://deb.debian.org/debian bullseye-updates|http://archive.debian.org/debian bullseye-updates|g' \
      /etc/apt/sources.list

RUN apt-get update -qq && apt-get install -y --allow-unauthenticated \
    build-essential \
    libpq-dev \
    nodejs \
    postgresql-client \
    chromium \
    chromium-driver

WORKDIR /app

RUN gem update --system 3.4.22

COPY Gemfile /app/Gemfile
COPY Gemfile.lock /app/Gemfile.lock
RUN bundle install

COPY . /app
