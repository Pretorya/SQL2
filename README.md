🐕 Dog Walking Platform (Airbnb for Dog Walks)
📖 Project Description

This project is a Ruby on Rails application inspired by an "Airbnb for dog walks" concept.
It allows dog owners to connect with dogsitters who can walk their dogs in exchange for money.

The goal of this exercise is to practice:

Rails models and associations

Database migrations

Join tables (many-to-many relationships)

Seeding a database with sample data

🧱 Models & Database Structure

The application contains the following models:

🏙 City

city_name :string

A city has many dogs

A city has many dogsitters

🐕 Dog

name :string

city_id :integer

A dog belongs to a city

A dog has many strolls

A dog has many dogsitters through strolls

🧍 Dogsitter

first_name :string

last_name :string

city_id :integer

A dogsitter belongs to a city

A dogsitter has many strolls

A dogsitter has many dogs through strolls

🚶 Stroll (join table)

day :datetime

time :integer

dog_id :integer

dogsitter_id :integer

A stroll links one dog and one dogsitter.

🔗 Associations (Logical Schema)

City has_many :dogs

City has_many :dogsitters

Dog belongs_to :city

Dog has_many :strolls

Dog has_many :dogsitters, through: :strolls

Dogsitter belongs_to :city

Dogsitter has_many :strolls

Dogsitter has_many :dogs, through: :strolls

Stroll belongs_to :dog

Stroll belongs_to :dogsitter