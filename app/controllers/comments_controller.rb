class CommentsController < ApplicationController
  before_action :authenticate_user!, only: [:create, :like]

  def create
    @post = Post.find(params[:post_id])
    @comment = @post.comments.build(comment_params)
    @comment.save
    redirect_to @post
  end

  def like
    comment = Comment.find(params[:id])
    comment.increment!(:likes_count)
    redirect_back fallback_location: root_path
  end

  private

  def comment_params
    params.require(:comment).permit(:message)
  end
end
