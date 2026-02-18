class ApplicationController < ActionController::Base
  before_action :authenticate_user!

  def default_url_options
    if Rails.env.production?
      { host: ENV["DOMAIN"] }
    else
      { host: "localhost:3000" }
    end
  end
end
