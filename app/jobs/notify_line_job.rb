class NotifyLineJob < ApplicationJob
  queue_as :cron

  def perform(target_id, message_text)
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
