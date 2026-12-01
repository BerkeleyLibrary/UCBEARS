module HealthChecks
  class LoginCheck < OkComputer::Check
    def check
      res = Rack::MockRequest.new(Rails.application).get(
        '/login',
        'HTTP_HOST' => 'localhost',
        'HTTPS' => 'on',
      )
      mark_message "GET /login returned status #{res.status}"
      mark_failure unless res.successful?
    rescue StandardError => e
      mark_message "GET /login failed: #{e.class.name}"
      mark_failure
    end
  end
end
