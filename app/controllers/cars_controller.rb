class CarsController < ApplicationController

    def create 
        #byebug
        @car = Car.new(car_params)

        if @car.save
            redirect_to root_path
        else
            raise 'Error - Car not created'    
        end
    end

    private
    def car_params
        params.require(:car).permit(:model,:year,:color,:is_selling)
    end

end
