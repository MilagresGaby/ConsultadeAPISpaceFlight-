class PostsController < ApplicationController
  before_action :set_post, only: [:show, :update, :destroy]

  # GET /posts or /posts.json
  def index
    @posts = Post.all
  end

  # GET /posts/1 or /posts/1.json
  def show
  end

  #GET /posts/new
  def new
    @post = Post.new
  end
  
  # GET /posts/1/edit
  def edit 
  end


  # POST /posts or /posts.json
  def create
    @post = Post.new(post_params)

    if @post.save
      render json: @post, status: :created
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /posts/1
  def update
    if @post.update(post_params)
      render json: @post
    else
      render json: @post.errors, status: :unprocessable_entity
    end
  end

  # DELETE /posts/1
  def destroy
    @post.destroy
  end

  private

    def set_post
      @post = Post.find(params[:id])
    end
  def article_params
    params.require(:article).permit(:title, :content, :published)
  end
end