EMAIL = "collin@example.com"
PASSWORD = "goskate"
PASSWORD_VAULT = {
  aws: {

    username: "collin", 
    password: "asdfadsa"

}
}

puts "Welcome to None Shall Pass - A Password Manager"
puts "Please sign in to continue"
print "Enter email: "
User_email = gets.chomp


if(User_email != EMAIL)then
  print "No ACESS"
  exit
else
 
  print "Enter password:"
  User_password = gets.chomp


end


unless User_password != PASSWORD

  puts "Hello #{User_email}."
  puts "What would you like do do?"
  puts "1. Add new service credentials"
  puts "2. Retrieve an existing services credentials"
  puts "3. Exit"
  user_selection = gets.chomp

else 
    puts "Invalid password"

end

case user_selection
when "1"
  print "Enter the name of the service: "
  new_service = gets.chomp
  PASSWORD_VAULT[new_service] = {}
 

  print "Please enter the username for this new service: "
  new_service_username = gets.chomp
  PASSWORD_VAULT[new_service]["username"] = new_service_username
 


  print "Please enter the password for this new service: "
  new_service_password = gets.chomp
  PASSWORD_VAULT[new_service]["password"] = new_service_password
 

when "2"
  print "Please enter the name of the service you wish to access credentials for: "
  requested_service_name = gets.chomp

  credentials = PASSWORD_VAULT[requested_service_name.to_sym]
  

  puts "Here are the credentials for #{requested_service_name}"
  credentials.each do |key, val|
    puts "#{key}: #{val}"
  end
else 
  puts "Exiting the program. Goodbye"
  exit
end