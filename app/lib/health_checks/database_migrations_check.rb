module HealthChecks
  class DatabaseMigrationsCheck < OkComputer::ActiveRecordMigrationsCheck
    def check
      super
    rescue ActiveRecord::ActiveRecordError => e
      mark_message "Unable to check migrations (#{e.class.name})"
      mark_failure
    end
  end
end
