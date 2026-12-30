# Porkins

A New Republic Fifth Fleet Asteroids-style game

## Install

[Download or clone Porkins](https://github.com/nr5f/porkins) and open a terminal in the project folder.

### Linux and macOS

[Install and activate mise-en-place](https://mise.jdx.dev/getting-started.html). Enable [Ruby version files](https://mise.jdx.dev/lang/ruby.html) globally so mise reads `.ruby-version`, then install Ruby and the game dependencies.

```sh
mise settings add idiomatic_version_file_enable_tools ruby
mise install
bundle install
```

### Windows

Install [Ruby 4.1.0 with DevKit (x64)](https://rubyinstaller.org/downloads/). Accept the defaults, finish the DevKit setup, then run `bundle install` in a new Command Prompt in the project folder.

## Run

We recommend ZJIT if `ruby --zjit -v` shows `+ZJIT`.

```sh
bundle exec ruby --zjit porkins.rb
```

Otherwise, run `bundle exec ruby porkins.rb`.
