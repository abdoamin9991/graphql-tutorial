class JwtService
  SECRET = Rails.application.credentials.secret_key_base

  def self.encode(payload)
    payload[:exp] = 24.hour.from_now.to_i
    JWT.encode(payload, SECRET)
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET).first
    HashWithIndifferentAccess.new decoded
  rescue JWT::DecodeError, JWT::ExpiredSignature
    nil
  end
end