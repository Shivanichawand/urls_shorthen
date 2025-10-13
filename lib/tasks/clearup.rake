namespace :urls do
	desc "Remove expired URLS"
	task cleanup: :environment do
		Url.where('expiration_date <= ?', Time.current).delete_all
		puts "Expired URLs cleaned!"
	end
end