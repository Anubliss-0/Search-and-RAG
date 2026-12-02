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
end
