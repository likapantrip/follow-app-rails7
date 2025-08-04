class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :tweets

  # フォローする側のUserから見た中間テーブルを「active_relationship」と再定義し、外部キー制約を設定
  has_many :active_relationships, class_name: "Relationship", foreign_key: :following_id
  # throughオプションで中間テーブル(active_relationships)と紐付け、sourceオプションで参照先モデル(follower)を指定
  has_many :followings, through: :active_relationships, source: :follower

  # フォローされる側のUserから見た中間テーブルを「passive_relationship」と再定義し、外部キー制約を設定
  has_many :passive_relationships, class_name: "Relationship", foreign_key: :follower_id
  # throughオプションで中間テーブル(passive_relationships)と紐付け、sourceオプションで参照先モデル(following)を指定
  has_many :followers, through: :passive_relationships, source: :following

  # フォローしているかどうか判定するメソッド
  def followed_by?(user)
    # 中間テーブルを参照して、ユーザーidと一致するfollowing_idが存在すればその情報を取得。存在しなければnilを返す
    follower =  passive_relationships.find_by(following_id: user.id)
    # followerに値が存在していればtrueを返し、存在していなければfalseを返す
    return follower.present?
  end
end