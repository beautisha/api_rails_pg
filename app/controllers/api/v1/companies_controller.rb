module Api
  module V1
    class CompaniesController < ApplicationController
      before_action :set_company, only: [ :show, :update, :destroy ]

      # для выполнения routes с ассоциацией
      def index
        # companies = Company.all
        # render json: { companies: companies }, except: [:created_at, :updated_at ]

        companies = Company.where(deleted: false)
        render json: { companies: companies }, except: [:created_at, :updated_at, :deleted ]
      end

      def show
        render json: @company
      end

      def create
        @company = Company.new(company_params)
        if @company.save
          render json: @company.as_json, status: :created
        else
          render json: {user: @company.errors, status: :no_content}
        end
      end

      def update
        if @company.update(company_params)
          render json: @company
        else
          render json: @company.errors, status: :unprocessable_entity
        end
      end

      def destroy
        @company.destroy
        render json: { deleted_company: @company,
                       code: 200,
                       status: :success,
        }
      end


      def mark_deleted
        company = Company.find(params[:company_id])
        if company.deleted
          puts "deleted: "
          render json: { deleted_company: [],
                         deleted_already: :not_modified,
          }
        else
          company.delete_company
          render json: { deleted_company: company,
                         code: 200,
                         status: :success,
          }
        end
      end



      private
      def set_company
        company = Company.find(params[:id])
        unless company.deleted
          @company = company
        end
        # @company = company
      end

      def company_params
        params.permit(:name, :location)
      end
    end
  end
end