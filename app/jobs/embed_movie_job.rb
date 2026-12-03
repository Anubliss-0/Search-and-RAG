class EmbedMovieJob < ApplicationJob
  include ActionView::RecordIdentifier

  queue_as :default

  def perform(movie)
    puts "running job"
    sleep 3

    @movie = movie
    embedding = RubyLLM.embed("title: #{@movie.title} synopsis: #{@movie.synopsis} director_name: #{@movie.director.first_name}")
    @movie.update(embedding: embedding.vectors)

    puts dom_id(@movie)
    Turbo::StreamsChannel.broadcast_replace_to(
      "movies",
      target: dom_id(@movie),
      partial: "movies/movie",
      locals: { movie: @movie }
    )
  end
end
