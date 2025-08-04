class RelationshipsController < ApplicationController
  def create
    # ログイン中のユーザーに紐づいている中間テーブルの値を全て取得し、インスタンスを生成
    follow = current_user.active_relationships.new(follower_id: params[:user_id])
    # フォローした記録をDBに保存
    follow.save
    # TOPページに移動
    redirect_to root_path
  end

  def destroy
    # ログイン中のユーザーと紐づいている中間テーブルの値を全て取得し、find_byメソッドを使用して該当する情報をDBから取得
    follow = current_user.active_relationships.find_by(follower_id: params[:user_id])
    # DBからフォローした記録を削除
    follow.destroy
    # TOPページに移動
    redirect_to root_path
  end
end