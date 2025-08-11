require "line/bot"

class Line::WebhookController < ApplicationController
  # APIコントローラはそもそもCSRF保護が有効ではないので、Webhook用途ならprotect_from_forgeryの記述をしなくて問題なし
  # protect_from_forgery with: :null_session

  def callback
    body = request.raw_post
    signature = request.env["HTTP_X_LINE_SIGNATURE"]

    client = Line::Bot::Client.new do |c|
      c.channel_token  = ENV["LINE_CHANNEL_TOKEN"]
      c.channel_secret = ENV["LINE_CHANNEL_SECRET"]
    end

    unless client.validate_signature(body, signature)
      Rails.logger.warn "[LINE] invalid signature"
      head :bad_request and return
    end

    client.parse_events_from(body).each do |event|
      Rails.logger.info "[LINE] source=#{event['source'].inspect}"
      # ここで groupId を保存したり返信したり
    end

    head :ok
  end
end
