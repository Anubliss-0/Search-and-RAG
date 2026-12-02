class Movie < ApplicationRecord
  after_create :set_embedding
  belongs_to :director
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

  def set_embedding
    embedding = RubyLLM.embed("title: #{title} synopsis: #{synopsis} director_name: #{director_name}")
    update(embedding: embedding.vectors)
  end

  def director_name
    [director.first_name, director.last_name].compact.join(" ")
  end
end
