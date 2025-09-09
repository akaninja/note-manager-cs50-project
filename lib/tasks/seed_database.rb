require_relative '../../app/models/base_model.rb'
require_relative '../../app/models/user.rb'
require_relative '../../app/models/note.rb'
require_relative '../../app/models/label.rb'
require_relative '../../app/models/notelabel.rb'

# Add more lines below to create more objects in the database.
# To create and populate your database run the following commands:
#   rake db_create
#   rake db_seed
# To drop the database, run 'rake db_drop'.

user = User.create(email: "user@email.com", password: "123456")
other_user = User.create(email: "other_user@email.com", password: "123456")

first_note = Note.new(title: "Groceries", description: "Milk, rice, bean, bread", user_id: user.id).save
second_note = Note.new(title: "Notebook review", description: "Great value", user_id: other_user.id).save

home_label = Label.new(name: "Home").save
work_label = Label.new(name: "Work").save
links_label = Label.new(name: "Links").save
todo_label = Label.new(name: "ToDo").save
finance_label = Label.new(name: "Finance").save
toread_label = Label.new(name: "Read Later").save

Notelabel.new(note_id: first_note.id, label_id: home_label.id).save
Notelabel.new(note_id: first_note.id, label_id: todo_label.id).save
Notelabel.new(note_id: second_note.id, label_id: home_label.id).save
Notelabel.new(note_id: second_note.id, label_id: finance_label.id).save

