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

  def add_labels(labels_ids = [])
    labels_ids.each { |id| Notelabel.new(note_id: self.id, label_id: id).save }
    self
  end

  def delete_labels
    notelabels.each { |nl| Notelabel.delete(nl.id) }
    self
  end

  def update_labels(labels_ids = [])
    delete_labels
    add_labels(labels_ids)
    self
  end

  def notelabels
    has_many('notelabels', self.id)
  end

  def labels
    has_many_through("labels", "notelabels", self.id)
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
