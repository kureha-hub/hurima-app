class LikesController < ApplicationController
    before_action :authenticate_user!

    def index
        @liked_tweets = current_user.liked_tweets.includes(:user)
    end

    def create
        # すでにlikeしていれば再利用，なければ作成
        like = current_user.likes.find_or_create_by(tweet_id: params[:tweet_id])

        respond_to do |format|
        format.json { render json: { like_id: like.id } }
        format.html { redirect_back fallback_location: root_path }
        end
    end

    def destroy
        like = current_user.likes.find_by(tweet_id: params[:tweet_id])
        like.destroy if like.present?

        respond_to do |format|
        format.json { render json: { message: "deleted" } }
        format.html { redirect_back fallback_location: root_path }
        end
    end
end
