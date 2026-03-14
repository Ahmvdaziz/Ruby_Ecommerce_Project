
require 'sinatra'
require 'sqlite3'

DB = SQLite3::Database.new 'store.db'

DB.execute <<-SQL
CREATE TABLE IF NOT EXISTS products (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT,
  price REAL,
  description TEXT
);
SQL

DB.execute <<-SQL
CREATE TABLE IF NOT EXISTS orders (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  product_id INTEGER,
  quantity INTEGER
);
SQL

get '/' do
  @products = DB.execute("SELECT * FROM products")
  erb :index
end

get '/products/new' do
  erb :new_product
end

post '/products' do
  DB.execute("INSERT INTO products (name, price, description) VALUES (?, ?, ?)",
  params[:name], params[:price], params[:description])
  redirect '/'
end

post '/order/:id' do
  DB.execute("INSERT INTO orders (product_id, quantity) VALUES (?, ?)",
  params[:id], params[:quantity])
  redirect '/'
end
