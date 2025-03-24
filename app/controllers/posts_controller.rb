class PostsController < ApplicationController
  before_action :set_post, only: [ :show, :update, :destroy ]
  before_action :authorize_user!, only: [ :update, :destroy ]

  # GET /posts
  def index
    posts = Post.all
    render json: posts, include: [:user, :comments]
  end

  # GET /posts/:id
  def show
    render json: @post, include: [:user, :comments]
  end

  # POST /posts
  def create
    post = current_user.posts.build(post_params)
    if post.save
      render json: post, status: :created
    else
      render json: { errors: post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /posts/:id
  def update
    if @post.update(post_params)
      render json: @post
    else
      render json: { errors: @post.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    @post.destroy
    head :no_content
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def authorize_user!
    render json: { error: "Not Authorized" }, status: :unauthorized unless @post.user == current_user
  end

  def post_params
    # Expect tags as an array. For example: { "tags": ["ruby", "rails"] }
    params.require(:post).permit(:title, :body, tags: [])
  end
end
