Note Manager
============

Project for CS50 course.

This is a simple note manager application built with Ruby.

The application is built using Ruby 3.4.4, Rack and SQLite3. I avoided using web frameworks,
like Sinatra and Rails, to learn more about their internals.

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

## Rspec

Use the `rspec` command to run automated tests.

### Some references:

- A Rack application from scratch, parts [1](https://tommaso.pavese.me/2016/06/05/a-rack-application-from-scratch-part-1-introducting-rack/), [2](https://tommaso.pavese.me/2016/07/26/a-rack-application-from-scratch-part-2-routes-and-controllers/),  [3](https://tommaso.pavese.me/2016/08/01/a-rack-application-from-scratch-part-3-view-templates/), [4](https://tommaso.pavese.me/2016/10/09/a-rack-application-from-scratch-part-4-models-and-persistence/).
- [The Definitive Guide to Rack for Ruby and Rails Developers](https://dev.to/software_writer/the-definitive-guide-to-rack-for-ruby-and-rails-developers-41n3)

- [How to Build a Web App with and without Rails Libraries](https://shopify.engineering/building-web-app-ruby-rails)


