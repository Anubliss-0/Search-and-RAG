class MoviesController < ApplicationController
  def index
    if params[:query].present?
      @movies = Movie.search(params[:query])
    else
      @movies = Movie.all
    end
  end

  def show
    @movie = Movie.find(params[:id])
  end

  def similar
    @movie = Movie.find(params[:id])
    @results = @movie.nearest_neighbors(:embedding, distance: "euclidean").first(3)
  end

  def new
    @movie = Movie.new
  end

  def create
    @movie = Movie.new(movie_params)
    if @movie.save
      EmbedMovieJob.perform_later(@movie)
      redirect_to movies_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def movie_params
    params.require(:movie).permit(:title, :year, :synopsis, :director_id)
  end
end
