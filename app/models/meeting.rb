class Meeting < ApplicationRecord
  belongs_to :recovery_community
  belongs_to :location, optional: true
  belongs_to :join_info, optional: true

  def name
    if self[:name]
      self[:name]
    else
      recovery_community.name
    end
  end

  def day(timezone)
    unless self[:time]
      return "NA"
    end
    self[:time].to_time.in_time_zone(timezone).strftime("%A")
  end

  def meeting_time(timezone)
    unless self[:time]
      return "NA"
    end
    time_in_timezone = self[:time].to_time.in_time_zone(timezone)

    "#{time_in_timezone.hour}:#{time_in_timezone.min}"
  end
end
