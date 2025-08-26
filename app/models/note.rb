class Note < BaseModel
  attr_accessor :id, :title, :description, :user_id
  attr_reader :created_at, :errors

  def initialize(attributes = {})
    @id = attributes[:id]
    @user_id = attributes[:user_id]
    @title = attributes[:title]
    @description = attributes[:description]
    @errors = []
  end

  def to_hash
    {
      id: @id,
      user_id: @user_id,
      title: @title,
      description: @description,
      created_at: @created_at,
    }
  end

  def valid?
    validate_presence_of(:title, :description, :user_id)

    return false if @errors.any?

    true
  end

  def save
    return false unless valid?

    super
  end

  def update(attributes = {})
    attributes.each_pair { |k,v| self.send((k.to_s + "=").to_sym, v) }
    return false unless valid?

    super
  end
end
