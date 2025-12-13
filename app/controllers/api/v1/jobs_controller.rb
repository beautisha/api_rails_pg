module Api
  module V1
    class JobsController < ApplicationController
      before_action :set_job, only: [:show, :update, :destroy]

      # для выполнения routes с ассоциацией
      def index
        if params[:company_id]
          @jobs = Company.find(params[:company_id]).jobs
        else
          @jobs = Job.all
        end
        render json: { jobs: @jobs }, except: [:created_at, :updated_at]
      end

      def show
        render json: @job
      end

      def create
        @job = Job.new(job_params)
        if @job.save
          render json: @job.as_json, status: :created
        else
          render json: { user: @job.errors, status: :no_content }
        end
      end

      def update
        if @job.update(job_params)
          render json: @job
        else
          render json: @job.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @job.destroy
        render json: @job
      end

      private

      def set_job
        if params[:company_id]
          @job = Company.find(params[:company_id]).jobs.find(params[:id])
        else
          @job = Job.find(params[:id])
        end
      end

      def job_params
        params.permit(:place, :company_id, :name)
      end
    end
  end
end

