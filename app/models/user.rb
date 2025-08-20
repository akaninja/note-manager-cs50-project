require 'bcrypt'

class User < BaseModel
  include BCrypt
  attr_accessor :email, :id, :password_digest
  attr_reader :created_at, :errors

  def initialize(attributes = {})
    @email = attributes[:email]
    @password = attributes[:password]
    @id = attributes[:id]
    @password_digest = attributes[:password_digest]
    @created_at = attributes[:created_at]
    @errors = []
  end

  def password
    @password ||= Password.new(@password_digest)
  end

  def password=(new_password)
    @password = Password.create(new_password)
    self.password_digest = @password
  end

  def to_hash
    {
      id: @id,
      email: @email,
      password: @password,
      password_digest: @password_digest,
      created_at: @created_at
    }
  end

  def to_json
    to_hash.to_ json
  end

  def valid?
    validate_presence_of(:email, :password)

    return false if @errors.any?

    true
  end

  def save
    return false unless valid?

    super
  end

  def self.create(attributes = {})
    user = User.new(email: attributes[:email])
    user.password = attributes[:password]
    user.save
  end

  def self.authenticate(email, password)
    user = User.find_by(email: email).first
    return user if (user && user.password == password)

    false
  end
end
