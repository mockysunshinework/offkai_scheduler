class NotifyLineJob < ApplicationJob
  queue_as :cron

  def perform(target_id, message_text)
    raise "LINE credentials missing" if ENV["LINE_CHANNEL_TOKEN"].blank? ||  ENV["LINE_CHANNEL_SECRET"].blank?
    raise "target_id missing" if target_id.blank?

    client = Line::Bot::Client.new do |config|
      config.channel_token = ENV["LINE_CHANNEL_TOKEN"]
      config.channel_secret = ENV["LINE_CHANNEL_SECRET"]
    end

    message  = {
      type: 'text',
      text: message_text
    }
    client.push_message(target_id, message)
  end
end
