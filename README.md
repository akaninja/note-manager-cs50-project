Note Manager
============

Project for CS50 course.

This is a simple note manager application built with Ruby.

The application was built using Ruby 3.4.4, Rack, SQLite3 and Bootstrap 5.
I avoided using gems, like Sinatra and Rails, to practice implementing some the web framework internals.

`BaseModel` and `BaseController` classes were implemented to isolate certain
code responsibilities and can be inherited to new models and controllers.

`Router` and `Database` classes were implemented to deal with managing requests and managing the database.

This is not the safest way to create web application for real world use.

When I started implementing this project I used AI to give a base structure for the application, because I thought it would save me time. However it ended up adding too many useless lines of code. That is why the first few commits present some code that is later completely removed.

## Features

- Login with a pre-created user (available after seeding the database);
- Register notes with a title, description and add labels;
- Edit and delete notes;
- Filter notes by search term.

## Development

You can use **Docker** and **docker-compose** to run development environment:

```
docker-compose run --rm --service-ports web bash
```

Install dependencies:

```
bin/setup
```

Run the application:

```
bin/dev
```

Visit `localhost:3000` in your web browser to see the application running.
Note that the above command runs `rackup -p 3000 --host 0.0.0.0`
and you might need to change this for your context.

## Rake commands

You can use rake commands to create and drop the database:

```
rake db_create

rake db_drop
```

To populate the development database run `rake db_seed`.
Edit the `lib/tasks/seed_database.rb` file to add custom objects to the database.

The database will be seeded with a couple of users for navigation:

```
email: user@email.com
password: 123456
email: other_user@email.com
password: 123456
```

## Rspec

Rspec is configured but system tests are not working properly.
Only unit tests are currently running.

Run tests with `rspec` command.

## Feature suggestions to be implemented

- Custom labels.
- User registration.
- Admin user and user management (edit email and password, two factor authentication etc).
- Add asynchronous execution in the background for reminders.
- Rich text editor for description.
- Add attachments to notes.

### Some references:

- A Rack application from scratch, parts [1](https://tommaso.pavese.me/2016/06/05/a-rack-application-from-scratch-part-1-introducting-rack/), [2](https://tommaso.pavese.me/2016/07/26/a-rack-application-from-scratch-part-2-routes-and-controllers/),  [3](https://tommaso.pavese.me/2016/08/01/a-rack-application-from-scratch-part-3-view-templates/), [4](https://tommaso.pavese.me/2016/10/09/a-rack-application-from-scratch-part-4-models-and-persistence/).
- [The Definitive Guide to Rack for Ruby and Rails Developers](https://dev.to/software_writer/the-definitive-guide-to-rack-for-ruby-and-rails-developers-41n3)

- [How to Build a Web App with and without Rails Libraries](https://shopify.engineering/building-web-app-ruby-rails)


