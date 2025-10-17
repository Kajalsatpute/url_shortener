class ShortenedUrlsController < ApplicationController
  def index
    @shortened_urls = ShortenedUrl.all
  end

  def new
    @shortened_url = ShortenedUrl.new
  end

  def create
    @shortened_url = ShortenedUrl.new(shortened_url_params)
    if @shortened_url.save
      redirect_to shortened_urls_path
    else
      render :new
    end
  end

  def show
    @shortened_url = ShortenedUrl.find(params[:id])
  end

  private

  def shortened_url_params
    params.require(:shortened_url).permit(:original_url)
  end
end
