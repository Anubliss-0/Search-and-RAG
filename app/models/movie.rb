class Movie < ApplicationRecord
  belongs_to :director
  searchkick

  def search_data
    {
      title: title,
      synopsis: synopsis,
      director_name: director_name
    }
  end

  private

  def director_name
    [director.first_name, director.last_name].compact.join(" ")
  end
end
