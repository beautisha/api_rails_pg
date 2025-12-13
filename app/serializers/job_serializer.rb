# frozen_string_literal: true

class JobSerializer < ActiveModel::Serializer
  attributes :id, :name, :place, :company_id
end
