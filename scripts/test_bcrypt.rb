encrypted_pass = BCrypt::Password.create("puppies")
puts encrypted_pass

decrypted_password = BCrypt::Password.new(encrypted_pass)
puts decrypted_password == "puppies"
puts decrypted_password == "kittens"