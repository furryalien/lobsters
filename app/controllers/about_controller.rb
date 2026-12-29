class AboutController < ApplicationController
  caches_page :about
  before_action :show_title_h1, only: [:about, :privacy]

  def four_oh_four
    @title = "Resource Not Found"
    @requested_path = request.original_fullpath
    render action: "404", status: 404, formats: [:html]
  end

  def about
    begin
      @title = "About"
      # about.html.erb is all about lobste.rs and refuses to render for any other site
      render action: (Rails.application.name == "Lobsters") ? "about" : "site"
    rescue ActionView::MissingTemplate
      render layout: "application", html: "<h1>A mystery."
    end
    raise "Seriously, write your own about page." if @homeabout
  end

  # lets browsers add this site's search
  def opensearch
    render formats: [:xml], layout: false, content_type: "application/opensearchdescription+xml"
  end

  def privacy
    @title = "Privacy Policy"
    render action: "privacy"
  rescue ActionView::MissingTemplate
    render layout: "application", html: <<-HTML
        <blockquote>You have zero privacy anyway. Get over it.</blockquote>
        <p>Scott McNealy</p>
    HTML
  end

  def robots
    render formats: [:text], layout: false
  end
end
