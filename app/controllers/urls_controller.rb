class UrlsController < ApplicationController

	def index
		@urls = Url.all
	end

	def new 
		@url = Url.new
	end

	def create
		@url = Url.new(url_params)
		if url.save
			redirect_to urls_path, notice: 'Short URL created'
		else
			render :new, status: :unprocessable_entity
		end
	end

	def redirect
		url = Url.active.find_by(short_code: params[:short_code])
		if url.present?
			redirect_to url.original_url, allow_other_host: true
		else
			render plain: "URL expired or not found", status: :not_found
		end
	end

	private

	def url_params
		params.require(:url).permit(:original_url, :expiration_date)
	end

end