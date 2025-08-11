require "sidekiq/cron/job"
Sidekiq.configure_server do |config|
  schedule = YAML.load_file(Rails.root.join("config/sidekiq.yml"))
  Sidekiq::Cron::Job.load_from_hash(schedule["schedule"] || schedule[:schedule])
end