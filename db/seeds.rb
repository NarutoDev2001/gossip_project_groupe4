require 'faker'

Like.destroy_all
Comment.destroy_all
GossipTag.destroy_all
Tag.destroy_all
Gossip.destroy_all
User.destroy_all
City.destroy_all

10.times do
  City.create(name: Faker::Address.city, zip_code: Faker::Address.zip_code)
end

10.times do
  User.create(first_name: Faker::Name.first_name, last_name: Faker::Name.last_name,
              description: Faker::Lorem.sentence, email: Faker::Internet.email,
              age: rand(18..60), city: City.all.sample)
end

20.times do
  Gossip.create(title: Faker::Book.title, content: Faker::Lorem.paragraph, user: User.all.sample)
end

10.times do
  Tag.create(title: Faker::Book.genre)
end

Gossip.all.each do |gossip|
  GossipTag.create(gossip: gossip, tag: Tag.all.sample)
end

20.times do
  Comment.create(content: Faker::Lorem.sentence, user: User.all.sample, gossip: Gossip.all.sample)
end

20.times do
  if rand(2).zero?
    Like.create(user: User.all.sample, gossip: Gossip.all.sample)
  else
    Like.create(user: User.all.sample, comment: Comment.all.sample)
  end
end
