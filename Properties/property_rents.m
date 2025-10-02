%% Railroads

all_railroads = [defining_railroad(3), inputoutput_railroad(3),... 
    algorithm_railroad(3), testing_railroad(3)];
%   creating an array of the ownership values of all 4 railroad

player_1_railroads = nnz(ismember(all_railroads, 1));
%   the number of railroads owned by player 1

if player_1_railroads == 2
    if all_railroads(1) == 1
        defining_railroad(2) = 50;
    end
    
    if all_railroads(2) == 1
        inputoutput_railroad(2) = 50;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 50;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 50;
    end
%   if 2 railroads are owned by player 1, change the rent of each

elseif player_1_railroads == 3
    if all_railroads(1) == 1
        defining_railroad(2) = 100;
    end

    if all_railroads(2) == 1
        inputoutput_railroad(2) = 100;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 100;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 100;
    end
%   if 3 railroads are owned by player 1, change the rent of each

elseif player_1_railroads == 4
    if all_railroads(1) == 1
        defining_railroad(2) = 200;
    end

    if all_railroads(2) == 1
        inputoutput_railroad(2) = 200;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 200;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 200;
    end
end
%   if 4 railroads are owned by player 1, change the rent of each

player_2_railroads = nnz(ismember(all_railroads, 2));
%   the number of railroads owned by player 2

if player_2_railroads == 2
    if all_railroads(1) == 1
        defining_railroad(2) = 50;
    end

    if all_railroads(2) == 1
        inputoutput_railroad(2) = 50;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 50;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 50;
    end
%   if 2 railroads are owned by player 2, change the rent of each

elseif player_2_railroads == 3
    if all_railroads(1) == 1
        defining_railroad(2) = 100;
    end

    if all_railroads(2) == 1
        inputoutput_railroad(2) = 100;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 100;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 100;
    end
%   if 3 railroads are owned by player 2, change the rent of each

elseif player_2_railroads == 4
    if all_railroads(1) == 1
        defining_railroad(2) = 200;
    end

    if all_railroads(2) == 1
        inputoutput_railroad(2) = 200;
    end

    if all_railroads(3) == 1
        algorithm_railroad(2) = 200;
    end

    if all_railroads(4) == 1
        testing_railroad(2) = 200;
    end
end
%   if all railroads are owned by player 2, change the rent of each

%% Utilities

if electric_company(2) ~= 0 && water_company(2) ~= 0
    if electric_company(2) == water_company(2)
        electric_company(3) = 10;
        water_company(3) = 10;
    end
    %   Changing the rent for the number of utilities
end
%   If both utilities are owned

%% Command Window Way & Workspace Way

if (command_window_way(3) == 1 && workspace_way(3) == 1) || ...
    (command_window_way(3) == 2 && workspace_way(3) == 2)
    if command_window_way(4) == 2 
        switch command_window_way(5)
            case 1
                command_window_way(2) = 10;
            case 2
                command_window_way(2) = 30;
            case 3
                command_window_way(2) = 90;
            case 4
                command_window_way(2) = 160;
            case 5
                command_window_way(2) = 250;
        end
    end
    %   Changing the rent for the number of houses

    if workspace_way(4) == 2
        switch workspace_way(5)
            case 1
                workspace_way(2) = 20;
            case 2
                workspace_way(2) = 60;
            case 3
                workspace_way(2) = 180;
            case 4
                workspace_way(2) = 320;
            case 5
                workspace_way(2) = 450;
        end
    end
    %   Changing the rent for the number of houses
end

%% Scalar Street & Array Ave & Matrix Mile

if (scalar_street(3) == 1 && array_ave(3) == 1 && matrix_mile(3) == 1)... 
    || (scalar_street(3) == 2 && array_ave(3) == 2 && matrix_mile(3) == 2)
    if scalar_street(4) == 3
        switch scalar_street(5)
            case 1
                scalar_street(2) = 30;
            case 2
                scalar_street(2) = 90;
            case 3
                scalar_street(2) = 270;
            case 4
                scalar_street(2) = 400;
            case 5
                scalar_street(2) = 550;
        end
    end
    %   Changing the rent for the number of houses

    if array_ave(4) == 3
        switch array_ave(5)
            case 1
                array_ave(2) = 30;
            case 2
                array_ave(2) = 90;
            case 3
                array_ave(2) = 270;
            case 4
                array_ave(2) = 400;
            case 5
                array_ave(2) = 550;
        end
    end
    %   Changing the rent for the number of houses

    if matrix_mile(4) == 3
        switch matrix_mile(5)
            case 1
                matrix_mile(2) = 40;
            case 2
                matrix_mile(2) = 100;
            case 3
                matrix_mile(2) = 300;
            case 4
                matrix_mile(2) = 450;
            case 5
                matrix_mile(2) = 600;
        end
    end
    %   Changing the rent for the number of houses
end

%% Syntax Street & Logic Lane & Runtime Road

if (syntax_street(3) == 1 && logic_lane(3) == 1 && runtime_road(3) == 1)...
    || (syntax_street(3) == 2 && logic_lane(3) == 2 && runtime_road(3) ...
    == 2)
    if syntax_street(4) == 3
        switch syntax_street(5)
            case 1
                syntax_street(2) = 50;
            case 2
                syntax_street(2) = 150;
            case 3
                syntax_street(2) = 450;
            case 4
                syntax_street(2) = 625;
            case 5
                syntax_street(2) = 750;
        end
    end
    %   Changing the rent for the number of houses

    if logic_lane(4) == 3
        switch logic_lane(5)
            case 1
                logic_lane(2) = 50;
            case 2
                logic_lane(2) = 150;
            case 3
                logic_lane(2) = 450;
            case 4
                logic_lane(2) = 625;
            case 5
                logic_lane(2) = 750;
        end
    end
    %   Changing the rent for the number of houses

    if runtime_road(4) == 3
        switch runtime_road(5)
            case 1
                runtime_road(2) = 60;
            case 2
                runtime_road(2) = 180;
            case 3
                runtime_road(2) = 500;
            case 4
                runtime_road(2) = 700;
            case 5
                runtime_road(2) = 900;
        end
    end
    %   Changing the rent for the number of houses
end

%% Function Way & Plot Parkway & File Fairway

if (function_way(3) == 1 && plot_parkway(3) == 1 && file_fairway(3) ...
        == 1) || (function_way(3) == 2 && plot_parkway(3) == 2 && ...
        file_fairway(3) == 2)
    if function_way(4) == 3
        switch function_way(5)
            case 1
                function_way(2) = 70;
            case 2
                function_way(2) = 200;
            case 3
                function_way(2) = 550;
            case 4
                function_way(2) = 750;
            case 5
                function_way(2) = 950;
        end
    end
    %   Changing the rent for the number of houses

    if plot_parkway(4) == 3
        switch plot_parkway(5)
            case 1
                plot_parkway(2) = 70;
            case 2
                plot_parkway(2) = 200;
            case 3
                plot_parkway(2) = 550;
            case 4
                plot_parkway(2) = 750;
            case 5
                plot_parkway(2) = 950;
        end
    end
    %   Changing the rent for the number of houses

    if file_fairway(4) == 3
        switch file_fairway(5)
            case 1
                file_fairway(2) = 80;
            case 2
                file_fairway(2) = 220;
            case 3
                file_fairway(2) = 600;
            case 4
                file_fairway(2) = 800;
            case 5
                file_fairway(2) = 1000;
        end
    end
    %   Changing the rent for the number of houses
end

%% String Street & Logical Lane & Data Drive

if (string_street(3) == 1 && logical_lane(3) == 1 && data_drive(3) ...
        == 1) || (string_street(3) == 2 && logical_lane(3) == 2 && ...
        data_drive(3) == 2)
    if string_street(4) == 3
        switch string_street(5)
            case 1
                string_street(2) = 90;
            case 2
                string_street(2) = 250;
            case 3
                string_street(2) = 700;
            case 4
                string_street(2) = 875;
            case 5
                string_street(2) = 1050;
        end
    end
    %   Changing the rent for the number of houses

    if logical_lane(4) == 3
        switch logical_lane(5)
            case 1
                logical_lane(2) = 90;
            case 2
                logical_lane(2) = 250;
            case 3
                logical_lane(2) = 700;
            case 4
                logical_lane(2) = 875;
            case 5
                logical_lane(2) = 1050;
        end
    end
    %   Changing the rent for the number of houses

    if data_drive(4) == 3
        switch data_drive(5)
            case 1
                data_drive(2) = 100;
            case 2
                data_drive(2) = 300;
            case 3
                data_drive(2) = 750;
            case 4
                data_drive(2) = 925;
            case 5
                data_drive(2) = 1100;
        end
    end
    %   Changing the rent for the number of houses
end

%% While Way & Switch Street & For Freeway

if (while_way(3) == 1 && switch_street(3) == 1 && for_freeway(3) ...
        == 1) || (while_way(3) == 2 && switch_street(3) == 2 && ...
        for_freeway(3) == 2)
    if while_way(4) == 3
        switch while_way(5)
            case 1
                while_way(2) = 110;
            case 2
                while_way(2) = 330;
            case 3
                while_way(2) = 800;
            case 4
                while_way(2) = 975;
            case 5
                while_way(2) = 1150;
        end
    end
    %   Changing the rent for the number of houses

    if switch_street(4) == 3
        switch switch_street(5)
            case 1
                switch_street(2) = 110;
            case 2
                switch_street(2) = 330;
            case 3
                switch_street(2) = 800;
            case 4
                switch_street(2) = 975;
            case 5
                switch_street(2) = 1150;
        end
    end
    %   Changing the rent for the number of houses
    
    if for_freeway(4) == 3
        switch for_freeway(5)
            case 1
                for_freeway(2) = 120;
            case 2
                for_freeway(2) = 360;
            case 3
                for_freeway(2) = 850;
            case 4
                for_freeway(2) = 1025;
            case 5
                for_freeway(2) = 1200;
        end
    end
    %   Changing the rent for the number of houses
end

%% Break Broadway & Continue Circle

if (break_broadway(3) == 1 && continue_circle(3) == 1 && return_road(3) ...
        == 1) || (break_broadway(3) == 2 && continue_circle(3) == 2 && ...
        return_road(3) == 2)
    if break_broadway(4) == 3
        switch break_broadway(5)
            case 1
                break_broadway(2) = 130;
            case 2
                break_broadway(2) = 390;
            case 3
                break_broadway(2) = 900;
            case 4
                break_broadway(2) = 1100;
            case 5
                break_broadway(2) = 1275;
        end
    end
    %   Changing the rent for the number of houses

    if continue_circle(4) == 3
        switch continue_circle(5)
            case 1
                continue_circle(2) = 130;
            case 2
                continue_circle(2) = 390;
            case 3
                continue_circle(2) = 900;
            case 4
                continue_circle(2) = 1100;
            case 5
                continue_circle(2) = 1275;
        end
    end
    %   Changing the rent for the number of houses
    
    if return_road(4) == 3
        switch return_road(5)
            case 1
                return_road(2) = 150;
            case 2
                return_road(2) = 450;
            case 3
                return_road(2) = 1000;
            case 4
                return_road(2) = 1200;
            case 5
                return_road(2) = 1400;
        end
    end
    %   Changing the rent for the number of houses
end

%% Python Park & Matlab City
if (python_park(3) == 1 && matlab_city(3) == 1) || (python_park(3) ...
        == 2 && matlab_city(3) == 2) 
    if python_park(4) == 2
        switch python_park(5)
            case 1
                python_park(2) = 175;
            case 2
                python_park(2) = 500;
            case 3
                python_park(2) = 1100;
            case 4
                python_park(2) = 1300;
            case 5
                python_park(2) = 1500;
        end
    end
    %   Changing the rent for the number of houses

    if matlab_city(4) == 2
        switch matlab_city(5)
            case 1
                matlab_city(2) = 200;
            case 2
                matlab_city(2) = 600;
            case 3
                matlab_city(2) = 1400;
            case 4
                matlab_city(2) = 1700;
            case 5
                matlab_city(2) = 2000;
        end
    end
    %   Changing the rent for the number of houses
end
