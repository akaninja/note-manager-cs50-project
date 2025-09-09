task default: %w[test]

task :test do
  ruby "lib/tasks/test.rb"
end

task :db_create do
  ruby "lib/tasks/create_dev_database.rb"
  ruby "lib/tasks/create_test_database.rb"
end

task :db_create_dev do
  ruby "lib/tasks/create_dev_database.rb"
end

task :db_create_test do
  ruby "lib/tasks/create_test_database.rb"
end

task :db_drop do
  ruby "lib/tasks/drop_dev_database.rb"
  ruby "lib/tasks/drop_test_database.rb"
end

task :db_dev_drop do
  ruby "lib/tasks/drop_dev_database.rb"
end

task :db_test_drop do
  ruby "lib/tasks/drop_test_database.rb"
end

task :db_seed do
  ruby "lib/tasks/seed_database.rb"
end
