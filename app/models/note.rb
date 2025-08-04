class Note < BaseModel
  attr_accessor :id, :title, :description, :completed, :created_at, :errors
  def initialize(attributes = {})
    @id = attributes[:id]
    @title = attributes[:title]
    @description = attributes[:description]
    @errors = []
    validate_presence_of(:title, :description)
  end

  def to_hash
    {
      id: @id,
      title: @title,
      description: @description,
      created_at: @created_at,
    }
  end

  def to_json
    to_hash.to_ json
  end

  def valid?
    return false if @errors.any?
  end

  def save
    super if valid?

    false
  end

  private

  def validate_presence_of(*args)
    args.each do |sym|
      if self.send(sym) == "" or self.send(sym) == nil
        @errors << "#{sym.capitalize} can't be blank"
      end
    end
  end
end
