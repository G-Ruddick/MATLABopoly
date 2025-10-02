%% Player 2 turn
if player_2_position == 100
    fprintf("\n\tPlayer 2 is in MATLAB jail!\n\n")

    dice_roll = Roll;
    %   rolling dice to get out of jail

    if player_2_GOoJ > 0
        fprintf("\n\tPlayer 2 has a Get Out of Jail Free Card\n\n")

        player_2_position = 11 + sum(dice_roll);
        %   moving their piece

        player_2_GOoJ = player_2_GOoJ - 1;
        %   removing a GOOJ card

        property_spaces;
    %   if they have a GOOJ card, they automatically get out
        
    elseif dice_roll(1) == dice_roll(2)
        fprintf("\nPlayer 2 rolled doubles!\nPlayer 2 got out of " + ...
            "jail!\n\n")
        
        player_2_position = 11 + sum(dice_roll);
        %   moving the player

        property_spaces;
        %   updating the display
    
    elseif dice_roll(1) ~= dice_roll(2)
        fprintf("\nPlayer 2 didn't roll doubles!\nPlayer 2 is still " + ...
            "in jail!\n\n")
    end

else 
    dice_roll = Roll;
    %   rolling the dice for the player

    player_2_position = player_2_position + sum(dice_roll);
    %   moving the players position

    property_spaces;
    %   updating the map state
end

if player_2_position > 40
    if player_2_position == 100
    %   if the player is in jail, to go to go

    else
        player_2_position = player_2_position - 40;
        %   putting the player back in normal space
        
        player_2_cash = player_2_cash + 200;
        %   The player passed GO and gained $200
    
        fprintf("\nPlayer 2 Passed Go! \nPlayer 2 collected $200!\n\n")
    
        property_spaces;
        %   updating the player's position
    end
end
%   Reset to Go

if player_2_position == 31
    fprintf("\nPlayer 2 landed on GO TO JAIL!\n\n")

    player_2_position = 100;
    %   put the player in jail

    property_spaces;
    %   update the map state

%   GO TO JAIL

elseif player_2_position == 3 || player_2_position == 18 || ...
        player_2_position == 34

    fprintf("\nPlayer 2 Landed on Community Chest!\n\n")

    Community_Chest;
    %   running the community chest file

    if comminity_chest_space == 1 || comminity_chest_space == 2
        player_2_GOoJ = player_2_GOoJ + 1;
        %   giving the player a GOOJ card

    elseif comminity_chest_space == 3 || comminity_chest_space == 4 ...
            || comminity_chest_space == 5 || ...
            comminity_chest_space == 6 || comminity_chest_space == 7

        player_2_cash = player_2_cash + money_recieve;
        %   giving or taking the player cash

    elseif comminity_chest_space == 8 || comminity_chest_space == 9
        player_2_position = 1;

        player_2_cash = player_2_cash + 200;
        %   moving the player to go

        property_spaces;
        %   updating the map state

    end
%   Community Chest

elseif player_2_position == 8 || player_2_position == 23 || ...
        player_2_position == 37

    fprintf("\nPlayer 2 Landed on Chance!\n\n")

    Chance

    if chance_space == 1
        player_2_position = 100;
        %   put the player in jail

        property_spaces;
        %   updating the map state
            
    elseif chance_space == 2
        player_2_GOoJ = player_2_GOoJ + 1;
        %   giving the player a GOOJ card

    elseif chance_space == 3 || chance_space == 4 || ...
            chance_space == 5 || chance_space == 9 || ...
            chance_space == 10 || chance_space == 11

        player_2_cash = player_2_cash + money_recieve;
        %   giving or taking the player cash
    
    elseif chance_space == 6 || chance_space == 7 || ...
            chance_space == 8 || chance_space == 12 || ...
            chance_space == 13 || chance_space == 14

        player_2_cash = player_2_cash + money_recieve;
        player_1_cash = player_1_cash - money_recieve;
        %   transferring money from one player to another
    
    elseif chance_space == 15 || chance_space == 16
        player_2_position = 1;
        %   putting the player at go

        if chance_space == 15
            player_2_cash = player_2_cash + 200;
            %   giving the player $200
        end
        %   if the player is meant to be given $200

        property_spaces;
        %   updating the map state

    elseif chance_space == 17 || chance_space == 18
        player_2_position = movement;

        property_spaces;
        %   updating the map state
    end
% Chance

elseif player_2_position == 1
    fprintf("\nPlayer 2 landed on GO!\n\n")
%   if a player lands on Go

elseif player_2_position == 5
    fprintf("\nPlayer 2 landed on Income Tax! Player 2 lost $200.\n\n")
    player_2_cash = player_2_cash - 200;
%   Income Tax

elseif player_2_position == 39
    fprintf("\nPlayer 2 landed on Luxury Tax! Player 2 lost $75.\n\n")
    player_2_cash = player_2_cash - 75;
%   Luxury tax

elseif player_2_position == 21
    fprintf("\nPlayer 2 landed on Free Parking! Player 2 gained $400.\n\n")
    player_2_cash = player_2_cash + 400;
%   Free Parking

elseif player_2_position == 11
    fprintf("\nPlayer 2 is visiting Jail.\n\n")
end
%   Visiting Jail

if player_2_position == 2 || player_2_position == 4 || ...
        player_2_position == 6 || player_2_position == 7 || ...
        player_2_position == 9 || player_2_position == 10 || ...
        player_2_position == 12 || player_2_position == 13 || ...
        player_2_position == 14 || player_2_position == 15 || ...
        player_2_position == 16 || player_2_position == 17 || ...
        player_2_position == 19 || player_2_position == 20 || ...
        player_2_position == 22 || player_2_position == 24 || ...
        player_2_position == 25 || player_2_position == 26 || ...
        player_2_position == 27 || player_2_position == 28 || ...
        player_2_position == 29 || player_2_position == 30 || ...
        player_2_position == 32 || player_2_position == 33 || ...
        player_2_position == 35 || player_2_position == 36 || ...
        player_2_position == 38 || player_2_position == 40

    if player_2_position == 2
        fprintf("\nPlayer 2 landed on Command Window Way!\n\n")
        
        if command_window_way(3) == 1
            player_2_cash = player_2_cash - command_window_way(2);
            player_1_cash = player_1_cash + command_window_way(2);
            %   transferring cash from one player to another

        %   If the property is owned by the other player
            
            fprintf("\nPlayer 2 owes you $%d!\n\n", command_window_way(2))
            
        elseif command_window_way(3) == 0
            if player_2_cash <= command_window_way(1)
                fprintf("\nPlayer 2 did not buy Command Window Way\n\n")
            %   if the NPC cannot afford the property

            elseif player_2_cash > command_window_way(1)
                LTB = 10;
                %   starts the probability at 10%
                
                if workspace_way(3) == 2
                    LTB = LTB + 10;
                end
                %   increases the probability for every similar property
                %   that player owns

                LTB = LTB * (player_2_cash / command_window_way(1));
                %   multiplies the LTB by the ratio of cash to price
                %   The more money the player has, the more likely the NPC
                %   is to buying it

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - command_window_way(1);
                    %   player cash - price

                    command_window_way(3) = 2;
                    %   mark the property as owned by NPC

                    command_window_way(4) = command_window_way(4) + 1;
                    workspace_way(4) = workspace_way(4) + 1;
                    %   update each similar property to be owned

                    fprintf("\nPlayer 2 bought Command Window Way!\n\n")

                %   if the LTB is less than a random d100 number, buy

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy Command Window " + ...
                        "Way!\n\n")
                end
                %   if the LTB is more than a random d100 number, dont buy
            end
            %   If the NPC Can afford the property

        %   if no one owns the property
              
        elseif command_window_way(3) == 2
            if command_window_way(6) >= player_2_cash || ...
                    command_window_way(5) == 5 || ...
                    command_window_way(4)~= 2 || ...
                    command_window_way(3) ~= workspace_way(3)

            elseif command_window_way(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Command Window Way\n\n")
            %   if NPC cannot afford, they don't buy
            
            elseif command_window_way(6) < player_2_cash
                LTB = 30;
                %   set LTB to 30%

                LTB = LTB * (player_2_cash / command_window_way(6));
                %   multiplies the LTB by the ratio of cash to price
                %   The more money the player has, the more likely the NPC
                %   is to buying it

                if LTB >= randi(100)
                    command_window_way(5) = command_window_way(5) + 1;

                    property_house_spaces;
                    %   updates the map's display for the houses

                    player_2_cash = player_2_cash -...
                        command_window_way(6);
                    %   subtracts the price of a house from NPC's wallet

                    property_rents;
                    %   updates the rent

                    fprintf("\nPlayer 2 built a house on Command" + ...
                        " Window Way!\n\n")
                end
                %   if the LTB is less than a random d100 number, buy
            end 
        end

%
%   =====================
%   =====================
%   REPEAT FOR EACH SPACE
%   =====================
%   =====================
%
        
    elseif player_2_position == 4
        fprintf("\nPlayer 2 landed on Workspace Way!\n\n")
        
        if workspace_way(3) == 1
            player_2_cash = player_2_cash - workspace_way(2);
            player_1_cash = player_1_cash + workspace_way(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", workspace_way(2))
            
        elseif workspace_way(3) == 0
            if player_2_cash <= workspace_way(1)
                fprintf("\nPlayer 2 did not buy Workspace Way\n\n")

            elseif player_2_cash > workspace_way(1)
                LTB = 10;
                
                if workspace_way(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / workspace_way(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - workspace_way(1);

                    workspace_way(3) = 2;

                    command_window_way(4) = command_window_way(4) + 1;
                    workspace_way(4) = workspace_way(4) + 1;

                    fprintf("\nPlayer 2 bought Workspace Way!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy Workspace " + ...
                        "Way!\n\n")
                end
            end
              
        elseif workspace_way(3) == 2
            if workspace_way(6) >= player_2_cash || ...
                    workspace_way(5) == 5 || workspace_way(4)~= 2 || ...
                    command_window_way(3) ~= workspace_way(3)

            elseif workspace_way(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Workspace Way\n\n")
            
            elseif workspace_way(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / workspace_way(6));

                if LTB >= randi(100)
                    workspace_way(5) = workspace_way(5) + 1;

                    player_2_cash = player_2_cash - workspace_way(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Workspace Way!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 7
        fprintf("\nPlayer 2 landed on Scalar Street!\n\n")
        
        if scalar_street(3) == 1
            player_2_cash = player_2_cash - scalar_street(2);
            player_1_cash = player_1_cash + scalar_street(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", scalar_street(2))
            
        elseif scalar_street(3) == 0
            if player_2_cash <= scalar_street(1)
                fprintf("\nPlayer 2 did not buy Scalar Street.\n\n")

            elseif player_2_cash > scalar_street(1)
                LTB = 10;
                
                if scalar_street(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / scalar_street(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - scalar_street(1);

                    scalar_street(3) = 2;

                    scalar_street(4) = scalar_street(4) + 1;
                    array_ave(4) = array_ave(4) + 1;
                    matrix_mile(4) = matrix_mile(4) + 1;

                    fprintf("\nPlayer 2 bought Scalar Street!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Scalar Street!\n\n")
                end
            end
              
        elseif scalar_street(3) == 2
            if scalar_street(6) >= player_2_cash || ...
                    scalar_street(5) == 5 || scalar_street(4)~= 3 || ...
                    scalar_street(3) ~= array_ave(3) ||...
                    array_ave(3) ~= matrix_mile(3) ||...
                    matrix_mile(3) ~= scalar_street(3)

            elseif scalar_street(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Scalar Street\n\n")
            
            elseif scalar_street(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / scalar_street(6));

                if LTB >= randi(100)
                    scalar_street(5) = scalar_street(5) + 1;

                    player_2_cash = player_2_cash - scalar_street(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Scalar Street!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 9
       fprintf("\nPlayer 2 landed on Array Avenue!\n\n")
        
        if array_ave(3) == 1
            player_2_cash = player_2_cash - array_ave(2);
            player_1_cash = player_1_cash + array_ave(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", array_ave(2))
            
        elseif array_ave(3) == 0
            if player_2_cash <= array_ave(1)
                fprintf("\nPlayer 2 did not buy Array Avenue.\n\n")

            elseif player_2_cash > array_ave(1)
                LTB = 10;
                
                if array_ave(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / array_ave(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - array_ave(1);

                    array_ave(3) = 2;

                    scalar_street(4) = scalar_street(4) + 1;
                    array_ave(4) = array_ave(4) + 1;
                    matrix_mile(4) = matrix_mile(4) + 1;

                    fprintf("\nPlayer 2 bought Array Avenue!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Array Avenue!\n\n")
                end
            end
              
        elseif array_ave(3) == 2
            if array_ave(6) >= player_2_cash || ...
                    array_ave(5) == 5 || array_ave(4)~= 3 || ...
                    scalar_street(3) ~= array_ave(3) ||...
                    array_ave(3) ~= matrix_mile(3) ||...
                    matrix_mile(3) ~= scalar_street(3)

            elseif array_ave(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Array Avenue\n\n")
            
            elseif array_ave(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / array_ave(6));

                if LTB >= randi(100)
                    array_ave(5) = array_ave(5) + 1;

                    player_2_cash = player_2_cash - array_ave(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Array Avenue!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 10
        fprintf("\nPlayer 2 landed on Matrix Mile!\n\n")
        
        if matrix_mile(3) == 1
            player_2_cash = player_2_cash - matrix_mile(2);
            player_1_cash = player_1_cash + matrix_mile(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", matrix_mile(2))
            
        elseif matrix_mile(3) == 0
            if player_2_cash <= matrix_mile(1)
                fprintf("\nPlayer 2 did not buy Matrix Mile.\n\n")

            elseif player_2_cash > matrix_mile(1)
                LTB = 10;
                
                if matrix_mile(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / matrix_mile(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - matrix_mile(1);

                    matrix_mile(3) = 2;

                    scalar_street(4) = scalar_street(4) + 1;
                    array_ave(4) = array_ave(4) + 1;
                    matrix_mile(4) = matrix_mile(4) + 1;

                    fprintf("\nPlayer 2 bought Matrix Mile!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Matrix Mile!\n\n")
                end
            end
              
        elseif matrix_mile(3) == 2
            if matrix_mile(6) >= player_2_cash || ...
                    matrix_mile(5) == 5 || matrix_mile(4)~= 3 || ...
                    scalar_street(3) ~= array_ave(3) ||...
                    array_ave(3) ~= matrix_mile(3) ||...
                    matrix_mile(3) ~= scalar_street(3)

            elseif matrix_mile(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Matrix Mile\n\n")
            
            elseif matrix_mile(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / matrix_mile(6));

                if LTB >= randi(100)
                    matrix_mile(5) = matrix_mile(5) + 1;

                    player_2_cash = player_2_cash - matrix_mile(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Matrix Mile!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 12
        fprintf("\nPlayer 2 landed on Syntax Street!\n\n")
        
        if syntax_street(3) == 1
            player_2_cash = player_2_cash - syntax_street(2);
            player_1_cash = player_1_cash + syntax_street(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", syntax_street(2))
            
        elseif syntax_street(3) == 0
            if player_2_cash <= syntax_street(1)
                fprintf("\nPlayer 2 did not buy Syntax Street.\n\n")

            elseif player_2_cash > syntax_street(1)
                LTB = 10;
                
                if syntax_street(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / syntax_street(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - syntax_street(1);

                    syntax_street(3) = 2;

                    syntax_street(4) = syntax_street(4) + 1;
                    logic_lane(4) = logic_lane(4) + 1;
                    runtime_road(4) = runtime_road(4) + 1;

                    fprintf("\nPlayer 2 bought Syntax Street!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Syntax Street!\n\n")
                end
            end
              
        elseif syntax_street(3) == 2
            if syntax_street(6) >= player_2_cash || ...
                    syntax_street(5) == 5 || syntax_street(4)~= 3 || ...
                    logic_lane(3) ~= syntax_street(3) ||...
                    runtime_road(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3)

            elseif syntax_street(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Syntax Street!\n\n")
            
            elseif syntax_street(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / syntax_street(6));

                if LTB >= randi(100)
                    syntax_street(5) = syntax_street(5) + 1;

                    player_2_cash = player_2_cash - syntax_street(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Syntax Street!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 14
        fprintf("\nPlayer 2 landed on Logic Lane!\n\n")
        
        if logic_lane(3) == 1
            player_2_cash = player_2_cash - logic_lane(2);
            player_1_cash = player_1_cash + logic_lane(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", logic_lane(2))
            
        elseif logic_lane(3) == 0
            if player_2_cash <= logic_lane(1)
                fprintf("\nPlayer 2 did not buy Logic Lane.\n\n")

            elseif player_2_cash > logic_lane(1)
                LTB = 10;
                
                if logic_lane(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / logic_lane(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - logic_lane(1);

                    logic_lane(3) = 2;

                    syntax_street(4) = syntax_street(4) + 1;
                    logic_lane(4) = logic_lane(4) + 1;
                    runtime_road(4) = runtime_road(4) + 1;

                    fprintf("\nPlayer 2 bought Logic Lane!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Logic Lane!\n\n")
                end
            end
              
        elseif logic_lane(3) == 2
            if logic_lane(6) >= player_2_cash || ...
                    logic_lane(5) == 5 || logic_lane(4)~= 3 || ...
                    logic_lane(3) ~= syntax_street(3) ||...
                    runtime_road(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3)

            elseif logic_lane(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Logic Lane!\n\n")
            
            elseif logic_lane(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / logic_lane(6));

                if LTB >= randi(100)
                    logic_lane(5) = logic_lane(5) + 1;

                    player_2_cash = player_2_cash - logic_lane(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Logic Lane!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 15
        fprintf("\nPlayer 2 landed on Runtime Road!\n\n")
        
        if runtime_road(3) == 1
            player_2_cash = player_2_cash - runtime_road(2);
            player_1_cash = player_1_cash + runtime_road(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", runtime_road(2))
            
        elseif runtime_road(3) == 0
            if player_2_cash <= runtime_road(1)
                fprintf("\nPlayer 2 did not buy Runtime Road.\n\n")

            elseif player_2_cash > runtime_road(1)
                LTB = 10;
                
                if runtime_road(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / runtime_road(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - runtime_road(1);

                    runtime_road(3) = 2;

                    syntax_street(4) = syntax_street(4) + 1;
                    logic_lane(4) = logic_lane(4) + 1;
                    runtime_road(4) = runtime_road(4) + 1;

                    fprintf("\nPlayer 2 bought Runtime Road!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Runtime Road!\n\n")
                end
            end
              
        elseif runtime_road(3) == 2
            if runtime_road(6) >= player_2_cash || ...
                    runtime_road(5) == 5 || runtime_road(4)~= 3 || ...
                    logic_lane(3) ~= syntax_street(3) ||...
                    runtime_road(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3)

            elseif runtime_road(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Runtime Road!\n\n")
            
            elseif runtime_road(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / runtime_road(6));

                if LTB >= randi(100)
                    runtime_road(5) = runtime_road(5) + 1;

                    player_2_cash = player_2_cash - runtime_road(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Runtime Road!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 17
        fprintf("\nPlayer 2 landed on Function Way!\n\n")
        
        if function_way(3) == 1
            player_2_cash = player_2_cash - function_way(2);
            player_1_cash = player_1_cash + function_way(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", function_way(2))
            
        elseif function_way(3) == 0
            if player_2_cash <= function_way(1)
                fprintf("\nPlayer 2 did not buy Function Way.\n\n")

            elseif player_2_cash > function_way(1)
                LTB = 10;
                
                if function_way(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / function_way(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - function_way(1);

                    function_way(3) = 2;

                    function_way(4) = function_way(4) + 1;
                    plot_parkway(4) = plot_parkway(4) + 1;
                    file_fairway(4) = file_fairway(4) + 1;

                    fprintf("\nPlayer 2 bought Function Way!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Function Way!\n\n")
                end
            end
              
        elseif function_way(3) == 2
            if function_way(6) >= player_2_cash || ...
                    function_way(5) == 5 || function_way(4)~= 3 || ...
                    plot_parkway(3) ~= file_fairway(3) ||...
                    function_way(3) ~= plot_parkway(3) ||...
                    file_fairway(3) ~= function_way(3)

            elseif function_way(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Function Way!\n\n")
            
            elseif function_way(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / function_way(6));

                if LTB >= randi(100)
                    function_way(5) = function_way(5) + 1;

                    player_2_cash = player_2_cash - function_way(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Function Way!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 19
        fprintf("\nPlayer 2 landed on Plot Parkway!\n\n")
        
        if plot_parkway(3) == 1
            player_2_cash = player_2_cash - plot_parkway(2);
            player_1_cash = player_1_cash + plot_parkway(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", plot_parkway(2))
            
        elseif plot_parkway(3) == 0
            if player_2_cash <= plot_parkway(1)
                fprintf("\nPlayer 2 did not buy Plot Parkway.\n\n")

            elseif player_2_cash > plot_parkway(1)
                LTB = 10;
                
                if plot_parkway(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / plot_parkway(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - plot_parkway(1);

                    plot_parkway(3) = 2;

                    function_way(4) = function_way(4) + 1;
                    plot_parkway(4) = plot_parkway(4) + 1;
                    file_fairway(4) = file_fairway(4) + 1;

                    fprintf("\nPlayer 2 bought Plot Parkway!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Plot Parkway!\n\n")
                end
            end
              
        elseif plot_parkway(3) == 2
            if plot_parkway(6) >= player_2_cash || ...
                    plot_parkway(5) == 5 || plot_parkway(4)~= 3 || ...
                    plot_parkway(3) ~= file_fairway(3) ||...
                    function_way(3) ~= plot_parkway(3) ||...
                    file_fairway(3) ~= function_way(3)

            elseif plot_parkway(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Plot Parkway!\n\n")
            
            elseif plot_parkway(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / plot_parkway(6));

                if LTB >= randi(100)
                    plot_parkway(5) = plot_parkway(5) + 1;

                    player_2_cash = player_2_cash - plot_parkway(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Plot Parkway!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 20
       fprintf("\nPlayer 2 landed on File Fairway!\n\n")
        
        if file_fairway(3) == 1
            player_2_cash = player_2_cash - file_fairway(2);
            player_1_cash = player_1_cash + file_fairway(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", file_fairway(2))
            
        elseif file_fairway(3) == 0
            if player_2_cash <= file_fairway(1)
                fprintf("\nPlayer 2 did not buy File Fairway.\n\n")

            elseif player_2_cash > file_fairway(1)
                LTB = 10;
                
                if file_fairway(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / file_fairway(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - file_fairway(1);

                    file_fairway(3) = 2;

                    function_way(4) = function_way(4) + 1;
                    plot_parkway(4) = plot_parkway(4) + 1;
                    file_fairway(4) = file_fairway(4) + 1;

                    fprintf("\nPlayer 2 bought File Fairway!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "File Fairway!\n\n")
                end
            end
              
        elseif file_fairway(3) == 2
            if file_fairway(6) >= player_2_cash || ...
                    file_fairway(5) == 5 || file_fairway(4)~= 3 || ...
                    plot_parkway(3) ~= file_fairway(3) ||...
                    function_way(3) ~= plot_parkway(3) ||...
                    file_fairway(3) ~= function_way(3)

            elseif file_fairway(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "File Fairway!\n\n")
            
            elseif file_fairway(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / file_fairway(6));

                if LTB >= randi(100)
                    file_fairway(5) = file_fairway(5) + 1;

                    player_2_cash = player_2_cash - file_fairway(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "File Fairway!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 22
        fprintf("\nPlayer 2 landed on String Street!\n\n")
        
        if string_street(3) == 1
            player_2_cash = player_2_cash - string_street(2);
            player_1_cash = player_1_cash + string_street(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", string_street(2))
            
        elseif string_street(3) == 0
            if player_2_cash <= string_street(1)
                fprintf("\nPlayer 2 did not buy String Street.\n\n")

            elseif player_2_cash > string_street(1)
                LTB = 10;
                
                if string_street(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / string_street(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - string_street(1);

                    string_street(3) = 2;

                    string_street(4) = string_street(4) + 1;
                    logical_lane(4) = logical_lane(4) + 1;
                    data_drive(4) = data_drive(4) + 1;

                    fprintf("\nPlayer 2 bought String Street!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "File Fairway!\n\n")
                end
            end
              
        elseif string_street(3) == 2
            if string_street(6) >= player_2_cash || ...
                    string_street(5) == 5 || string_street(4)~= 3 || ...
                    logical_lane(3) ~= string_street(3) ||...
                    data_drive(3) ~= logical_lane(3) ||...
                    string_street(3) ~= data_drive(3)

            elseif string_street(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "String Street!\n\n")
            
            elseif string_street(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / string_street(6));

                if LTB >= randi(100)
                    string_street(5) = string_street(5) + 1;

                    player_2_cash = player_2_cash - string_street(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "String Street!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 24
        fprintf("\nPlayer 2 landed on Logical lane!\n\n")
        
        if logical_lane(3) == 1
            player_2_cash = player_2_cash - logical_lane(2);
            player_1_cash = player_1_cash + logical_lane(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", logical_lane(2))
            
        elseif logical_lane(3) == 0
            if player_2_cash <= logical_lane(1)
                fprintf("\nPlayer 2 did not buy Logical lane.\n\n")

            elseif player_2_cash > logical_lane(1)
                LTB = 10;
                
                if logical_lane(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / logical_lane(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - logical_lane(1);

                    logical_lane(3) = 2;

                    string_street(4) = string_street(4) + 1;
                    logical_lane(4) = logical_lane(4) + 1;
                    data_drive(4) = data_drive(4) + 1;

                    fprintf("\nPlayer 2 bought Logical lane!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Logical lane!\n\n")
                end
            end
              
        elseif logical_lane(3) == 2
            if logical_lane(6) >= player_2_cash || ...
                    logical_lane(5) == 5 || logical_lane(4)~= 3 || ...
                    logical_lane(3) ~= string_street(3) ||...
                    data_drive(3) ~= logical_lane(3) ||...
                    string_street(3) ~= data_drive(3)

            elseif logical_lane(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Logical lane!\n\n")
            
            elseif logical_lane(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / logical_lane(6));

                if LTB >= randi(100)
                    logical_lane(5) = logical_lane(5) + 1;

                    player_2_cash = player_2_cash - logical_lane(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Logical lane!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 25
       fprintf("\nPlayer 2 landed on Data Drive!\n\n")
        
        if data_drive(3) == 1
            player_2_cash = player_2_cash - data_drive(2);
            player_1_cash = player_1_cash + data_drive(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", data_drive(2))
            
        elseif data_drive(3) == 0
            if player_2_cash <= data_drive(1)
                fprintf("\nPlayer 2 did not buy Data Drive.\n\n")

            elseif player_2_cash > data_drive(1)
                LTB = 10;
                
                if data_drive(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / data_drive(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - data_drive(1);

                    data_drive(3) = 2;

                    string_street(4) = string_street(4) + 1;
                    logical_lane(4) = logical_lane(4) + 1;
                    data_drive(4) = data_drive(4) + 1;

                    fprintf("\nPlayer 2 bought Data Drive!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Data Drive!\n\n")
                end
            end
              
        elseif data_drive(3) == 2
            if data_drive(6) >= player_2_cash || ...
                    data_drive(5) == 5 || data_drive(4)~= 3 || ...
                    logical_lane(3) ~= string_street(3) ||...
                    data_drive(3) ~= logical_lane(3) ||...
                    string_street(3) ~= data_drive(3)

            elseif data_drive(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Data Drive!\n\n")
            
            elseif data_drive(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / data_drive(6));

                if LTB >= randi(100)
                    data_drive(5) = data_drive(5) + 1;

                    player_2_cash = player_2_cash - data_drive(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Data Drive!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 27
       fprintf("\nPlayer 2 landed on While Way!\n\n")
        
        if while_way(3) == 1
            player_2_cash = player_2_cash - while_way(2);
            player_1_cash = player_1_cash + while_way(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", while_way(2))
            
        elseif while_way(3) == 0
            if player_2_cash <= while_way(1)
                fprintf("\nPlayer 2 did not buy While Way.\n\n")

            elseif player_2_cash > while_way(1)
                LTB = 10;
                
                if while_way(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / while_way(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - while_way(1);

                    while_way(3) = 2;

                    while_way(4) = while_way(4) + 1;
                    switch_street(4) = switch_street(4) + 1;
                    for_freeway(4) = for_freeway(1) + 1;

                    fprintf("\nPlayer 2 bought While Way!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "While Way!\n\n")
                end
            end
              
        elseif while_way(3) == 2
            if while_way(6) >= player_2_cash || ...
                    while_way(5) == 5 || while_way(4)~= 3 || ...
                    while_way(3) ~= switch_street(3) ||...
                    for_freeway(3) ~= while_way(3) ||...
                    switch_street(3) ~= for_freeway(3)

            elseif while_way(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "While Way!\n\n")
            
            elseif while_way(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / while_way(6));

                if LTB >= randi(100)
                    while_way(5) = while_way(5) + 1;

                    player_2_cash = player_2_cash - while_way(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "While Way!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 28
        fprintf("\nPlayer 2 landed on Switch Street!\n\n")
        
        if switch_street(3) == 1
            player_2_cash = player_2_cash - switch_street(2);
            player_1_cash = player_1_cash + switch_street(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", switch_street(2))
            
        elseif switch_street(3) == 0
            if player_2_cash <= switch_street(1)
                fprintf("\nPlayer 2 did not buy Switch Street.\n\n")

            elseif player_2_cash > switch_street(1)
                LTB = 10;
                
                if switch_street(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / switch_street(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - switch_street(1);

                    switch_street(3) = 2;

                    while_way(4) = while_way(4) + 1;
                    switch_street(4) = switch_street(4) + 1;
                    for_freeway(4) = for_freeway(1) + 1;

                    fprintf("\nPlayer 2 bought Switch Street!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Switch Street!\n\n")
                end
            end
              
        elseif switch_street(3) == 2
            if switch_street(6) >= player_2_cash || ...
                    switch_street(5) == 5 || switch_street(4)~= 3 || ...
                    while_way(3) ~= switch_street(3) ||...
                    for_freeway(3) ~= while_way(3) ||...
                    switch_street(3) ~= for_freeway(3)

            elseif switch_street(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Switch Street!\n\n")
            
            elseif switch_street(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / switch_street(6));

                if LTB >= randi(100)
                    switch_street(5) = switch_street(5) + 1;

                    player_2_cash = player_2_cash - switch_street(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Switch Street!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 30
        fprintf("\nPlayer 2 landed on For Freeway!\n\n")
        
        if for_freeway(3) == 1
            player_2_cash = player_2_cash - for_freeway(2);
            player_1_cash = player_1_cash + for_freeway(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", for_freeway(2))
            
        elseif for_freeway(3) == 0
            if player_2_cash <= for_freeway(1)
                fprintf("\nPlayer 2 did not buy For Freeway.\n\n")

            elseif player_2_cash > for_freeway(1)
                LTB = 10;
                
                if for_freeway(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / for_freeway(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - for_freeway(1);

                    for_freeway(3) = 2;

                    while_way(4) = while_way(4) + 1;
                    switch_street(4) = switch_street(4) + 1;
                    for_freeway(4) = for_freeway(1) + 1;

                    fprintf("\nPlayer 2 bought For Freeway!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "For Freeway!\n\n")
                end
            end
              
        elseif for_freeway(3) == 2
            if for_freeway(6) >= player_2_cash || ...
                    for_freeway(5) == 5 || for_freeway(4)~= 3 || ...
                    while_way(3) ~= switch_street(3) ||...
                    for_freeway(3) ~= while_way(3) ||...
                    switch_street(3) ~= for_freeway(3)

            elseif for_freeway(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "For Freeway!\n\n")
            
            elseif for_freeway(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / for_freeway(6));

                if LTB >= randi(100)
                    for_freeway(5) = for_freeway(5) + 1;

                    player_2_cash = player_2_cash - for_freeway(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "For Freeway!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 32
      fprintf("\nPlayer 2 landed on Break Broadway!\n\n")
        
        if break_broadway(3) == 1
            player_2_cash = player_2_cash - break_broadway(2);
            player_1_cash = player_1_cash + break_broadway(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", break_broadway(2))
            
        elseif break_broadway(3) == 0
            if player_2_cash <= break_broadway(1)
                fprintf("\nPlayer 2 did not buy Break Broadway.\n\n")

            elseif player_2_cash > break_broadway(1)
                LTB = 10;
                
                if break_broadway(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / break_broadway(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - break_broadway(1);

                    break_broadway(3) = 2;

                    break_broadway(4) = break_broadway(4) + 1;
                    continue_circle(4) = continue_circle(4) + 1;
                    return_road(4) = return_road(4) + 1;

                    fprintf("\nPlayer 2 bought Break Broadway!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Break Broadway!\n\n")
                end
            end
              
        elseif break_broadway(3) == 2
            if break_broadway(6) >= player_2_cash || ...
                    break_broadway(5) == 5 || break_broadway(4)~= 3 || ...
                    continue_circle(3) ~= return_road(3) ||...
                    break_broadway(3) ~= continue_circle(3) ||...
                    return_road(3) ~= break_broadway(3)

            elseif break_broadway(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Break Broadway!\n\n")
            
            elseif break_broadway(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / break_broadway(6));

                if LTB >= randi(100)
                    break_broadway(5) = break_broadway(5) + 1;

                    player_2_cash = player_2_cash - break_broadway(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Break Broadway!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 33
      fprintf("\nPlayer 2 landed on Continue Circle!\n\n")
        
        if continue_circle(3) == 1
            player_2_cash = player_2_cash - continue_circle(2);
            player_1_cash = player_1_cash + continue_circle(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", continue_circle(2))
            
        elseif continue_circle(3) == 0
            if player_2_cash <= continue_circle(1)
                fprintf("\nPlayer 2 did not buy Continue Circle.\n\n")

            elseif player_2_cash > continue_circle(1)
                LTB = 10;
                
                if continue_circle(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / continue_circle(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - continue_circle(1);

                    continue_circle(3) = 2;

                    break_broadway(4) = break_broadway(4) + 1;
                    continue_circle(4) = continue_circle(4) + 1;
                    return_road(4) = return_road(4) + 1;

                    fprintf("\nPlayer 2 bought Continue Circle!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Continue Circle!\n\n")
                end
            end
              
        elseif continue_circle(3) == 2
            if continue_circle(6) >= player_2_cash || ...
                    continue_circle(5) == 5 || continue_circle(4)~= 3 || ...
                    continue_circle(3) ~= return_road(3) ||...
                    break_broadway(3) ~= continue_circle(3) ||...
                    return_road(3) ~= break_broadway(3)

            elseif continue_circle(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Continue Circle!\n\n")
            
            elseif continue_circle(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / continue_circle(6));

                if LTB >= randi(100)
                    continue_circle(5) = continue_circle(5) + 1;

                    player_2_cash = player_2_cash - continue_circle(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Continue Circle!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 35
       fprintf("\nPlayer 2 landed on Return Road!\n\n")
        
        if return_road(3) == 1
            player_2_cash = player_2_cash - return_road(2);
            player_1_cash = player_1_cash + return_road(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", return_road(2))
            
        elseif return_road(3) == 0
            if player_2_cash <= return_road(1)
                fprintf("\nPlayer 2 did not buy Return Road.\n\n")

            elseif player_2_cash > return_road(1)
                LTB = 10;
                
                if return_road(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / return_road(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - return_road(1);

                    return_road(3) = 2;

                    break_broadway(4) = break_broadway(4) + 1;
                    continue_circle(4) = continue_circle(4) + 1;
                    return_road(4) = return_road(4) + 1;

                    fprintf("\nPlayer 2 bought Return Road!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Return Road!\n\n")
                end
            end
              
        elseif return_road(3) == 2
            if return_road(6) >= player_2_cash || ...
                    return_road(5) == 5 || return_road(4)~= 3 || ...
                    continue_circle(3) ~= return_road(3) ||...
                    break_broadway(3) ~= continue_circle(3) ||...
                    return_road(3) ~= break_broadway(3)

            elseif return_road(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Return Road!\n\n")
            
            elseif return_road(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / return_road(6));

                if LTB >= randi(100)
                    return_road(5) = return_road(5) + 1;

                    player_2_cash = player_2_cash - return_road(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Return Road!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 38
      fprintf("\nPlayer 2 landed on Python Park!\n\n")
        
        if python_park(3) == 1
            player_2_cash = player_2_cash - python_park(2);
            player_1_cash = player_1_cash + python_park(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", python_park(2))
            
        elseif python_park(3) == 0
            if player_2_cash <= python_park(1)
                fprintf("\nPlayer 2 did not buy Python Park.\n\n")

            elseif player_2_cash > python_park(1)
                LTB = 10;
                
                if python_park(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / python_park(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - python_park(1);

                    python_park(3) = 2;

                    python_park(4) = python_park(4) + 1;
                    matlab_city(4) = matlab_city(4) + 1;

                    fprintf("\nPlayer 2 bought Python Park!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Python Park!\n\n")
                end
            end
              
        elseif python_park(3) == 2
            if python_park(6) >= player_2_cash || ...
                    python_park(5) == 5 || python_park(4)~= 2 || ...
                    python_park(3) ~= matlab_city(3)

            elseif python_park(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Python Park!\n\n")
            
            elseif python_park(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / python_park(6));

                if LTB >= randi(100)
                    python_park(5) = python_park(5) + 1;

                    player_2_cash = player_2_cash - python_park(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Python Park!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 40
       fprintf("\nPlayer 2 landed on Matlab City!\n\n")
        
        if matlab_city(3) == 1
            player_2_cash = player_2_cash - matlab_city(2);
            player_1_cash = player_1_cash + matlab_city(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", matlab_city(2))
            
        elseif matlab_city(3) == 0
            if player_2_cash <= matlab_city(1)
                fprintf("\nPlayer 2 did not buy Matlab City.\n\n")

            elseif player_2_cash > matlab_city(1)
                LTB = 10;
                
                if matlab_city(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / matlab_city(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - matlab_city(1);

                    matlab_city(3) = 2;

                    python_park(4) = python_park(4) + 1;
                    matlab_city(4) = matlab_city(4) + 1;

                    fprintf("\nPlayer 2 bought Matlab City!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Matlab City!\n\n")
                end
            end
              
        elseif matlab_city(3) == 2
            if matlab_city(6) >= player_2_cash || ...
                    matlab_city(5) == 5 || matlab_city(4)~= 2 || ...
                    python_park(3) ~= matlab_city(3)

            elseif matlab_city(6) >= player_2_cash
                fprintf("\nPlayer 2 did not build a house on " + ...
                    "Matlab City!\n\n")
            
            elseif matlab_city(6) < player_2_cash
                LTB = 30;

                LTB = LTB * (player_2_cash / matlab_city(6));

                if LTB >= randi(100)
                    matlab_city(5) = matlab_city(5) + 1;

                    player_2_cash = player_2_cash - matlab_city(6);

                    property_rents;

                    property_house_spaces;

                    fprintf("\nPlayer 2 built a house on " + ...
                        "Matlab City!\n\n")
                end
            end 
        end
 
    elseif player_2_position == 6
        fprintf("\nPlayer 2 landed on Defining Railroad!\n\n")
        
        if defining_railroad(3) == 1
            player_2_cash = player_2_cash - defining_railroad(2);
            player_1_cash = player_1_cash + defining_railroad(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", defining_railroad(2))
            
        elseif defining_railroad(3) == 0
            if player_2_cash <= defining_railroad(1)
                fprintf("\nPlayer 2 did not buy Defining Railroad.\n\n")

            elseif player_2_cash > defining_railroad(1)
                LTB = 10;
                
                if defining_railroad(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / defining_railroad(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - defining_railroad(1);

                    defining_railroad(3) = 2;

                    fprintf("\nPlayer 2 bought Defining Railroad!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Defining Railroad!\n\n")
                end
            end
              
        elseif defining_railroad(3) == 2
        end
 
    elseif player_2_position == 16
       fprintf("\nPlayer 2 landed on Inputoutput Railroad!\n\n")
        
        if inputoutput_railroad(3) == 1
            player_2_cash = player_2_cash - inputoutput_railroad(2);
            player_1_cash = player_1_cash + inputoutput_railroad(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", ...
                inputoutput_railroad(2))
            
        elseif inputoutput_railroad(3) == 0
            if player_2_cash <= inputoutput_railroad(1)
                fprintf("\nPlayer 2 did not buy Inputoutput Railroad.\n\n")

            elseif player_2_cash > inputoutput_railroad(1)
                LTB = 10;
                
                if inputoutput_railroad(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / inputoutput_railroad(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash -...
                        inputoutput_railroad(1);

                    inputoutput_railroad(3) = 2;

                    fprintf("\nPlayer 2 bought Inputoutput Railroad!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Inputoutput Railroad!\n\n")
                end
            end
              
        elseif inputoutput_railroad(3) == 2
        end
 
    elseif player_2_position == 26
       fprintf("\nPlayer 2 landed on Algorithm Railroad!\n\n")
        
        if algorithm_railroad(3) == 1
            player_2_cash = player_2_cash - algorithm_railroad(2);
            player_1_cash = player_1_cash + algorithm_railroad(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", algorithm_railroad(2))
            
        elseif algorithm_railroad(3) == 0
            if player_2_cash <= algorithm_railroad(1)
                fprintf("\nPlayer 2 did not buy Algorithm Railroad.\n\n")

            elseif player_2_cash > algorithm_railroad(1)
                LTB = 10;
                
                if algorithm_railroad(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / algorithm_railroad(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - algorithm_railroad(1);

                    algorithm_railroad(3) = 2;

                    fprintf("\nPlayer 2 bought Algorithm Railroad!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Algorithm Railroad!\n\n")
                end
            end
              
        elseif algorithm_railroad(3) == 2
        end
 
    elseif player_2_position == 36
       fprintf("\nPlayer 2 landed on Testing Railroad!\n\n")
        
        if testing_railroad(3) == 1
            player_2_cash = player_2_cash - testing_railroad(2);
            player_1_cash = player_1_cash + testing_railroad(2);

            fprintf("\nPlayer 2 owes you $%d!\n\n", testing_railroad(2))
            
        elseif testing_railroad(3) == 0
            if player_2_cash <= testing_railroad(1)
                fprintf("\nPlayer 2 did not buy Testing Railroad.\n\n")

            elseif player_2_cash > testing_railroad(1)
                LTB = 10;
                
                if testing_railroad(3) == 2
                    LTB = LTB + 10;
                end

                LTB = LTB * (player_2_cash / testing_railroad(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - testing_railroad(1);

                    testing_railroad(3) = 2;

                    fprintf("\nPlayer 2 bought Testing Railroad!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Testing Railroad!\n\n")
                end
            end
              
        elseif testing_railroad(3) == 2
        end
     
    elseif player_2_position == 13
        fprintf("\nPlayer 2 landed on Electric Company!\n\n")
        
        if electric_company(2) == 1
            player_2_cash = player_2_cash - sum(dice_roll)...
                * electric_company(3);
            player_1_cash = player_1_cash + sum(dice_roll)...
                * electric_company(3);

            fprintf("\nPlayer 2 owes you $%d!\n\n", sum(dice_roll) * ...
                electric_company(3) )
            
        elseif electric_company(2) == 0
            if player_2_cash <= electric_company(1)
                fprintf("\nPlayer 2 did not buy Electric Company.\n\n")

            elseif player_2_cash > electric_company(1)
                LTB = 10;
                
                if electric_company(2) == 2
                    LTB = LTB + 25;
                end

                LTB = LTB * (player_2_cash / electric_company(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - electric_company(1);

                    electric_company(2) = 2;

                    fprintf("\nPlayer 2 bought Electric Company!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Electric Company!\n\n")
                end
            end
              
        elseif electric_company(2) == 2
        end
 
    elseif player_2_position == 29
        fprintf("\nPlayer 2 landed on Water Company!\n\n")
        
        if water_company(2) == 1
            player_2_cash = player_2_cash - sum(dice_roll)...
                * water_company(3);
            player_1_cash = player_1_cash + sum(dice_roll)...
                * water_company(3);

            fprintf("\nPlayer 2 owes you $%d!\n\n", sum(dice_roll) * ...
                water_company(3) )
            
        elseif water_company(2) == 0
            if player_2_cash <= water_company(1)
                fprintf("\nPlayer 2 did not buy Water Company.\n\n")

            elseif player_2_cash > water_company(1)
                LTB = 10;
                
                if water_company(2) == 2
                    LTB = LTB + 25;
                end

                LTB = LTB * (player_2_cash / water_company(1));

                if LTB >= randi(100)
                    player_2_cash = player_2_cash - water_company(1);

                    water_company(2) = 2;

                    fprintf("\nPlayer 2 bought Water Company!\n\n")

                elseif LTB > randi(100)
                    fprintf("\nPlayer 2 did not buy " + ...
                        "Water Company!\n\n")
                end
            end
              
        elseif water_company(2) == 2
        end
    end
end