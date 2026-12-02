# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

directors_and_movies = [
  ["Christopher", "Nolan", "Inception", 2010, "A skilled thief enters dreams to steal secrets and is offered a chance to perform an impossible task."],
  ["Greta", "Gerwig", "Lady Bird", 2017, "A high-school senior navigates family tensions, friendship, and plans for life beyond her hometown."],
  ["Denis", "Villeneuve", "Arrival", 2016, "A linguist works to communicate with mysterious visitors whose arrival has unsettled the world."],
  ["Hayao", "Miyazaki", "Spirited Away", 2001, "A young girl enters a strange spirit world and searches for a way to rescue her parents."],
  ["Jordan", "Peele", "Get Out", 2017, "A weekend visit to meet a girlfriend’s family takes an unsettling turn."],
  ["Sofia", "Coppola", "Lost in Translation", 2003, "Two Americans form an unexpected connection while staying in Tokyo."],
  ["Bong", "Joon Ho", "Parasite", 2019, "A struggling family becomes entangled with a wealthy household, with increasingly surprising consequences."],
  ["Ava", "DuVernay", "Selma", 2014, "The film follows the 1965 voting-rights marches from Selma to Montgomery."],
  ["Wes", "Anderson", "The Grand Budapest Hotel", 2014, "A hotel concierge and his protégé become involved in a dispute over a valuable inheritance."],
  ["Chloé", "Zhao", "Nomadland", 2020, "After losing her home, a woman travels through the American West and builds a life on the road."],
  ["Alfonso", "Cuarón", "Children of Men", 2006, "In a future facing human infertility, a former activist is asked to protect a woman with a rare pregnancy."],
  ["Kathryn", "Bigelow", "The Hurt Locker", 2008, "A bomb-disposal team faces the pressures and risks of its work during the Iraq War."],
  ["Rian", "Johnson", "Knives Out", 2019, "A detective investigates the death of a celebrated mystery novelist and questions the writer’s family."],
  ["Patty", "Jenkins", "Wonder Woman", 2017, "An Amazon warrior leaves her island home to confront the devastation of a world at war."],
  ["Taika", "Waititi", "Hunt for the Wilderpeople", 2016, "A boy and his reluctant foster uncle become the focus of a search in the New Zealand wilderness."],
  ["Peter", "Jackson", "The Lord of the Rings: The Fellowship of the Ring", 2001, "A hobbit begins a dangerous journey to destroy a powerful ring."],
  ["Ang", "Lee", "Crouching Tiger, Hidden Dragon", 2000, "A stolen sword draws together warriors whose loyalties and desires are tested."],
  ["Barry", "Jenkins", "Moonlight", 2016, "A young man’s life unfolds across three stages as he explores identity, family, and belonging."],
  ["David", "Fincher", "The Social Network", 2010, "A dramatized account of the creation of Facebook and the conflicts surrounding its early growth."],
  ["Richard", "Linklater", "Boyhood", 2014, "A boy grows up over twelve years as his family and circumstances change."]
]

directors_and_movies.each do |first_name, last_name, title, year, synopsis|
  director = Director.find_or_create_by!(first_name: first_name, last_name: last_name)

  director.movies.find_or_create_by!(title: title) do |movie|
    movie.year = year
    movie.synopsis = synopsis
  end
end