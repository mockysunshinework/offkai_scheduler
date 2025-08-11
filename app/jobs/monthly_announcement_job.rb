class MonthlyAnnouncementJob < ApplicationJob
  queue_as :cron # ← sidekiq.ymlの :queues にある "cron" に流す

  def perform
    Rails.logger.info "[MonthlyAnnouncementJob] running at #{Time.zone.now}"

    message_text = 'みなさん、こんにちは。今月も報告会を開催しようと思います。'
    target_id = ENV["LINE_USER_ID_MASAHIRO"]

    NotifyLineJob.perform_later(target_id, message_text)
  end
end
