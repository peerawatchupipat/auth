# to encrypt a secret, use BCrypt::Password.create(secret)
# to test a secret, use BCrypt::Password.new(encrypted) == secret
# run this file using rails runner scripts/encryption.rb

puts "testing bcrypt encryption"
puts "-----------"
# TODO:
# 1. encrypt a secret and puts encrypted string
password = "puppies"
encrypted = BCrypt::Password.create(password)
puts encrypted

# 2. prepare encrypted string for testing
saved_encrypted = BCrypt::Password.new(encrypted)
puts saved_encrypted == "kittens"
puts saved_encrypted == "puppies"
# 3. test secret against prepared encrypted string
