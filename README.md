Note Manager
============

Project for CS50 course.
This is a simple note manager application built with Ruby.
It allows users to create, read, update, and delete notes.
Web frameworks were avoided, and the application is built using Ruby 3.4.4, Rack,
SQLite3, 

You can use **Docker** and **docker-compose** to run development environment:

```
docker-compose run --service-ports web bash
```

Then install dependencies:

```
bin/setup
```

Run the application:

```
rackup -p 3000
```

Visit `localhost:3000` in your web browser to see the application running. 
If the application seems not to be running, you might try adding `--host` to the `rackup` command:

```
rackup -p 3000 --host 0.0.0.0
```



### Some references:

- A Rack application from scratch, parts [1](https://tommaso.pavese.me/2016/06/05/a-rack-application-from-scratch-part-1-introducting-rack/), [2](https://tommaso.pavese.me/2016/07/26/a-rack-application-from-scratch-part-2-routes-and-controllers/),  [3](https://tommaso.pavese.me/2016/08/01/a-rack-application-from-scratch-part-3-view-templates/), [4](https://tommaso.pavese.me/2016/10/09/a-rack-application-from-scratch-part-4-models-and-persistence/).
- [The Definitive Guide to Rack for Ruby and Rails Developers](https://dev.to/software_writer/the-definitive-guide-to-rack-for-ruby-and-rails-developers-41n3)

- [How to Build a Web App with and without Rails Libraries](https://shopify.engineering/building-web-app-ruby-rails)


