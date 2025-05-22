# Todo Application

A basic Ruby on Rails Todo app with enhanced user visit tracking and time-based greetings.

## Features

- Manage todos: create, view, edit, and delete tasks.
- Track total visits across the site.
- Track visits per individual page.
- Show how long ago the user last visited.
- Display a greeting based on the current time of day.
- Basic styling with CSS for a clean, modern look.
- RSpec tests for the Todo model.

## Setup

1. Clone the repository.
2. Run `bundle install` to install dependencies.
3. Run `rails db:create db:migrate` to set up the database.
4. Start the server with `rails server`.
5. Visit `http://localhost:3000` in your browser.

## Testing

Run tests with:

```bash
bundle exec rspec


## Testing

    Visit tracking and greetings rely on Rails sessions.

    CSS styles are located in app/assets/stylesheets/application.css.

    Make sure your browser accepts cookies for session tracking.
```
