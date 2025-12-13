# frozen_string_literal: true

class GeekSerializer < ActiveModel::Serializer
  attributes :id, :name, :stack, :resume
end
