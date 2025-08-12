class MonthlyAnnouncementJob < ApplicationJob
  queue_as :cron # ← sidekiq.ymlの :queues にある "cron" に流す

  def perform
    Rails.logger.info "[MonthlyAnnouncementJob] running at #{Time.zone.now}"

    first_of_month = Time.zone.today.beginning_of_month
    run_date = BusinessCalendar.next_business_day(first_of_month)
    # 実行時刻を設定
    run_at = run_date.in_time_zone.change(hour: 9)

    message_text = 'みなさん、こんにちは。今月も報告会を開催しようと思います。'
    target_id = ENV["LINE_USER_ID_MASAHIRO"]

    # 送信日かつ送信時刻を過ぎている場合は即時送信する
    if Time.zone.now >= run_at && Time.zone.today == run_date
      NotifyLineJob.perform_later(target_id, message_text)
      Rails.logger.info "[MonthlyAnnouncementJob] sent immediately (run at #{run_at})"
    else
      # 送信日の送信時刻に送信する
      NotifyLineJob.set(wait_until: run_at).perform_later(target_id, message_text)
      Rails.logger.info "[MonthlyAnnouncementJob] scheduled for #{run_at})"
    end
  end
end
