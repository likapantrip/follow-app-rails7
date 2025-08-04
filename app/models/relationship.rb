class Relationship < ApplicationRecord
  belongs_to :following, class_name: "User" # Userモデルに対して、2つのアソシエーションを組む
  belongs_to :follower, class_name: "User" # Userモデルに対して、2つのアソシエーションを組む
end