module FindRecord
  extend ActiveSupport::Concern

  included do
    # Only apply if the action actually exists in this controller
    if action_methods.include?("show")
      before_action :set_record, only: [ :show ]
    end

    if action_methods.include?("update")
      before_action :set_record, only: [ :update ]
    end

    if action_methods.include?("destroy")
      before_action :set_record, only: [ :destroy ]
    end
  end

  private

  def set_record
    model_class = controller_name.classify.constantize
    instance_variable_set("@#{controller_name.singularize}", model_class.find(params[:id]))
  end
end
