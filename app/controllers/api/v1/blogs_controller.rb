  class Api::V1::BlogsController < ApplicationController



      # GET /api/v1/blogs
      def index
        blogs = Blog.all.order(published_at: :desc)
        render json: blogs
      end

      # GET /api/v1/blogs/:id
      def show
        blog = Blog.find(params[:id])
        render json: blog
      end

      # POST /api/v1/blogs/sync
      def sync
        result = SpaceFlightNewsService.new.fetch_blogs

        if result[:success]
          render json: { message: "Sincronização concluída" }
        else
          render json: { error: result[:error] }, status: :unprocessable_entity
        end
      end 
  end

