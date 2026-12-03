class Movie < ApplicationRecord
  after_create_commit -> { broadcast_prepend_to "movies", target: "movies" }
  belongs_to :director
  accepts_nested_attributes_for :director, reject_if: :all_blank
  has_neighbors :embedding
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
