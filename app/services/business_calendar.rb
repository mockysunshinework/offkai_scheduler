class BusinessCalendar
  class << self

    # 週末の判定
    def weekend?(date)
      date.saturday? || date.sunday?
    end

    # 祝日の判定
    def holiday?(date)
      HolidayJp.holiday?(date)
    end

    # 土日祝の翌日を返す
    def next_business_day(date)
      date = date.to_date
      date += 1.day while weekend?(date) || holiday?(date)

      date
    end
  end
end