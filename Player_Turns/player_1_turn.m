player_1_action = 'n';
%   resetting the player's action input

%% Player 1 turn
if player_1_position == 100
    fprintf("\n\tYou are in MATLAB jail!\n\n")

    dice_roll = Roll;
    %   uses the Roll function

    if player_1_GOoJ > 0
        fprintf("\n\tYou have a Get Out of Jail Free Card\n\n")

        player_1_position = 11 + sum(dice_roll);    % moving the player
        %   move the players position

        player_1_GOoJ = player_1_GOoJ - 1;
        %   removes a GOOJ card

        property_spaces;    %   updates the map's piece positions

    % if the player has a GOOJ card, they get out 
    
    elseif dice_roll(1) == dice_roll(2)
        fprintf("\nYou rolled doubles!\nYou got out of jail!\n\n")
        
        player_1_position = 11 + sum(dice_roll);    % moving the player

        property_spaces;    %   updates the map's piece positions
    
    %   if the player rolls doubles, they get out

    elseif dice_roll(1) ~= dice_roll(2)
        fprintf("\nYou didn't roll doubles!\nYou are still in jail!\n\n")
    end

%   if player 1 is in jail

else
    while any(player_1_action ~= '1')
        
        fprintf("It is your turn. What would you like to do?\n")
        fprintf("\t1) Roll\n\t2) Properties\n\t3) Player Statistics\n\n")
    
        player_1_action = input('Input: ','s');     % player action input
    
        while any(player_1_action ~= '1') && any(player_1_action ~= '2')...
                && any(player_1_action ~= '3')
    
            fprintf('\nPlease type "1" or "2" or "3"\n\n')
    
            player_1_action = input('Input: ','s');  % player action input
        end
    
        if player_1_action == '3'
            player_statistics;  % Shows the player's statistics
    
        elseif player_1_action == '2'
            Properties;     %   displaying the property values
        
        elseif player_1_action == '1'
            dice_roll = Roll;   % running the roll function 
            
            player_1_position = player_1_position + sum(dice_roll);
            %   moving the player to a new position
    
            property_spaces;    %   updates the map's piece positions
        end
    
    end
    %   the player must roll to continue
    
    if player_1_position > 40
        if player_1_position ==  100
        %   if the player is in jail, they don't get reset to go
        
        else
            player_1_position = player_1_position - 40;
            %   resetting the player to go
            
            player_1_cash = player_1_cash + 200;
            %   player passed go so they collect $200
        
            fprintf("\nYou Passed Go! \nCollect $200!\n\n")
        
            property_spaces;    %   updates the map's piece positions
        end
    end
end
%   Reset to Go

if player_1_position == 31
    fprintf("\nYou created an Infinite Loop!\n\tGO TO JAIL!\n\n")

    player_1_position = 100;
    %   moving the player to the jail position

    property_spaces;    %   updates the map's piece positions

%   GO TO JAIL
    
elseif player_1_position == 3 || player_1_position == 18 || ...
        player_1_position == 34

    fprintf("\nYou Landed on Community Chest!\n\n")

    Community_Chest

    if comminity_chest_space == 1 || comminity_chest_space == 2
        player_1_GOoJ = player_1_GOoJ + 1;

    elseif comminity_chest_space == 3 || comminity_chest_space == 4 ...
            || comminity_chest_space == 5 || ...
            comminity_chest_space == 6 || comminity_chest_space == 7

        player_1_cash = player_1_cash + money_recieve;

    elseif comminity_chest_space == 8 || comminity_chest_space == 9
        player_1_position = 1;

        player_1_cash = player_1_cash + 200;

        property_spaces;    %   updates the map's piece positions

    end
%   Community Chest

elseif player_1_position == 8 || player_1_position == 23 || ...
        player_1_position == 37

    fprintf("\nYou Landed on Chance!\n\n")

    Chance

    if chance_space == 1
        player_1_position = 100;
        %   moving the player to Jail

        property_spaces;    %   updates the map's piece positions
            
    elseif chance_space == 2
        player_1_GOoJ = player_1_GOoJ + 1;

    elseif chance_space == 3 || chance_space == 4 || ...
            chance_space == 5 || chance_space == 9 || ...
            chance_space == 10 || chance_space == 11

        player_1_cash = player_1_cash + money_recieve;
    
    elseif chance_space == 6 || chance_space == 7 || ...
            chance_space == 8 || chance_space == 12 || ...
            chance_space == 13 || chance_space == 14

        player_1_cash = player_1_cash + money_recieve;
        player_2_cash = player_2_cash - money_recieve;
    
    elseif chance_space == 15 || chance_space == 16
        player_1_position = 1;

        if chance_space == 15
            player_1_cash = player_1_cash + 200;
        end

        property_spaces;    %   updates the map's piece positions

    elseif chance_space == 17 || chance_space == 18
        player_1_position = movement;
        %   moving the player to a random property

        property_spaces;    %   updates the map's piece positions
    end
% Chance

elseif player_1_position == 1
    fprintf("\nYou landed on GO!\n\n")

elseif player_1_position == 5
    fprintf("\nYou landed on Income Tax! Loose $200.\n\n")
    player_1_cash = player_1_cash - 200;

elseif player_1_position == 39
    fprintf("\nYou landed on Luxury Tax! Loose $75.\n\n")
    player_1_cash = player_1_cash - 75;

elseif player_1_position == 21
    fprintf("\nYou landed on Free Parking! Gain $400.\n\n")
    player_1_cash = player_1_cash + 400;

elseif player_1_position ==  11
    fprintf("\nYou are visiting jail.\nWhat would you like to do:\n")
    fprintf("\t1) End turn \n\t2) Properties \n\t3) Player Statistics\n\n")
    
    while player_1_action ~= '1'
        player_1_action = input('Input: ','s');     % player action input

        while any(player_1_action ~= '1') && ...
                any(player_1_action~= '2') && ...
                any(player_1_action ~= '3')
    
            fprintf('\nPlease type "1" or "2" or "3" \n\n')
    
            player_1_action = input('Input: ','s');   % player action input
        end

        if player_1_action == '1'

        elseif player_1_action == '2'
            Properties;     % Runs the properties file

        elseif player_1_action == '3'
            player_statistics;  % Shows the player's statistics
        end
    end
end

%% Landing on A property

if player_1_position ==  2 || player_1_position ==  4 || ...
        player_1_position ==  6 || player_1_position ==  7 || ...
        player_1_position ==  9 || player_1_position ==  10 || ...
        player_1_position ==  12 || player_1_position ==  13 || ...
        player_1_position ==  14 || player_1_position ==  15 || ...
        player_1_position ==  16 || player_1_position ==  17 || ...
        player_1_position ==  19 || player_1_position ==  20 || ...
        player_1_position ==  22 || player_1_position ==  24 || ...
        player_1_position ==  25 || player_1_position ==  26 || ...
        player_1_position ==  27 || player_1_position ==  28 || ...
        player_1_position ==  29 || player_1_position ==  30 || ...
        player_1_position ==  32 || player_1_position ==  33 || ...
        player_1_position ==  35 || player_1_position ==  36 || ...
        player_1_position ==  38 || player_1_position ==  40

    player_1_action = 'n';

    if player_1_position == 2
        fprintf("\nYou landed on Command Window Way!\n\n")
        
        if command_window_way(3) == 2
            player_1_cash = player_1_cash - command_window_way(2);
            player_2_cash = player_2_cash + command_window_way(2);
        %   if the property is owned by the other player, trade cash

            fprintf("\nYou owe $%d to Player 2\n\n", command_window_way(2))
            
        elseif command_window_way(3) == 0
            if command_window_way(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\nWhat " + ...
                    "would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                        
                    end
                    %   the player must roll to continue
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  
                        % Shows the player's statistics
                    end
                end
            %   if they cannot afford the property

            elseif command_window_way(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass " + ...
                        "Property\n\t3) Properties\n\t4) Player " + ...
                        "Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            command_window_way(1);
                        %   subtracting the price from player's wallet
    
                        command_window_way(3) = 1;
                        %   marking the property as owned
                        
                        command_window_way(4) = command_window_way(4)...
                            + 1;
                        %   marking that that type o property is owned

                        workspace_way(4) = workspace_way(4) + 1;
                        %   marking that that type o property is owned
    
                        fprintf("\nYou bought Command Window Way!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy Command "+ ...
                            "Window Way.\n\n")
                    %   if they pass, they end their turn
        
                    elseif player_1_action == '3'
                        Properties;     
                        %   Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  
                        %   Shows the player's statistics
                    end
                end
            end
            %   if they can afford the property

        %   if the property is not owned, they can buy or pass

        elseif command_window_way(3) == 1
            if command_window_way(6) >= player_1_cash || ...
                    command_window_way(5) == 5 || command_window_way(4)...
                    ~= 2 || command_window_way(3) ~= workspace_way(3)

                while player_1_action ~= '1'
                    fprintf("\nYou cannot buy a house right now" + ...
                        ".\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            %   if they player cant afford or buy any houses

            else
                while player_1_action ~= '2' 
                    if command_window_way(5) == 5
                        continue
                    end
                    %   if all possible houses have been bought, pass turn
                    
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            command_window_way(6);
                        %   subtracting the house price from their wallet
    
                        command_window_way(5) = command_window_way(5)...
                            + 1;
                        %   marking that the property has one more house
    
                        property_rents;
                        %   updating the property rent

                        property_house_spaces;
                        %   updating the map to add the house
    
                        fprintf("\nYou bought a house on " + ...
                            "Command Window Way!\n\n")
                            
                    elseif player_1_action == '2'
                    %   the player ends their turn
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  
                        %   Shows the player's statistics
                    end
                end
            end
            %   if the player can afford and is able to a house
        end
        %   if the property is owned by the player

%
%   =====================
%   =====================
%   REPEAT FOR EACH SPACE
%   =====================
%   =====================
%

    elseif player_1_position == 4
        fprintf("\nYou landed on Workspace Way!\n\n")
        
        if workspace_way(3) == 2
            player_1_cash = player_1_cash - workspace_way(2);
            player_2_cash = player_2_cash + workspace_way(2);

            fprintf("\nYou owe $%d to Player 2\n\n", workspace_way(2))
            
        elseif workspace_way(3) == 0
            if workspace_way(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\nWhat " + ...
                    "would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif workspace_way(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Property" + ...
                        "\n\t3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" or ' ...
                            '"4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            workspace_way(1);
    
                        workspace_way(3) = 1;
    
                        workspace_way(4) = workspace_way(4) + 1;
                        command_window_way(4) = command_window_way(4) + 1;
    
                        fprintf("\nYou bought Workspace Way!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy Work" + ...
                            "space Way.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif workspace_way(3) == 1
            if workspace_way(6) >= player_1_cash || ...
                    workspace_way(5) == 5 || workspace_way(4)...
                    ~= 2 || command_window_way(3) ~= workspace_way(3)

                while player_1_action ~= '1'
                    if workspace_way(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now.\n\n" + ...
                        "What would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                        "Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            workspace_way(6);
    
                        workspace_way(5) = workspace_way(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "Workspace Way!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end
    

    elseif player_1_position == 7
        fprintf("\nYou landed on Scalar Street!\n\n")
        
        if scalar_street(3) == 2
            player_1_cash = player_1_cash - scalar_street(2);
            player_2_cash = player_2_cash + scalar_street(2);

            fprintf("\nYou owe $%d to Player 2\n\n", scalar_street(2))
            
        elseif scalar_street(3) == 0
            if scalar_street(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif scalar_street(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            scalar_street(1);
    
                        scalar_street(3) = 1;
    
                        scalar_street(4) = scalar_street(4) + 1;
                        array_ave(4) = array_ave(4) + 1;
                        matrix_mile(4) = matrix_mile(4) + 1;
    
                        fprintf("\nYou bought Scalar Street!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Scalar Street.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif scalar_street(3) == 1
            if scalar_street(6) >= player_1_cash || ...
                    scalar_street(5) == 5 || scalar_street(4)...
                    ~= 3 || matrix_mile(3) ~= array_ave(3) ||...
                    matrix_mile(3) ~= scalar_street(3) || ...
                    array_ave(3) ~= scalar_street(3)

                while player_1_action ~= '1'
                    if scalar_street(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            scalar_street(6);
    
                        scalar_street(5) = scalar_street(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "Scalar Street!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 9
        fprintf("\nYou landed on Array Avenue!\n\n")
        
        if array_ave(3) == 2
            player_1_cash = player_1_cash - array_ave(2);
            player_2_cash = player_2_cash + array_ave(2);

            fprintf("\nYou owe $%d to Player 2\n\n", array_ave(2))
            
        elseif array_ave(1) == 0
            if array_ave(3) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif array_ave(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            array_ave(1);
    
                        array_ave(3) = 1;
    
                        scalar_street(4) = scalar_street(4) + 1;
                        array_ave(4) = array_ave(4) + 1;
                        matrix_mile(4) = matrix_mile(4) + 1;
    
                        fprintf("\nYou bought Array Avenue!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Array Avenue.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif array_ave(3) == 1
            if array_ave(6) >= player_1_cash || ...
                    array_ave(5) == 5 || array_ave(4)...
                    ~= 3 || matrix_mile(3) ~= array_ave(3) ||...
                    matrix_mile(3) ~= scalar_street(3) || ...
                    array_ave(3) ~= scalar_street(3)

                while player_1_action ~= '1'
                    if array_ave(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            array_ave(6);
    
                        array_ave(5) = array_ave(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "Array Avenue!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 10
        fprintf("\nYou landed on Matrix Mile!\n\n")
        
        if matrix_mile(3) == 2
            player_1_cash = player_1_cash - matrix_mile(2);
            player_2_cash = player_2_cash + matrix_mile(2);

            fprintf("\nYou owe $%d to Player 2\n\n", matrix_mile(2))
            
        elseif matrix_mile(3) == 0
            if matrix_mile(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif matrix_mile(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            matrix_mile(1);
    
                        matrix_mile(3) = 1;
    
                        scalar_street(4) = scalar_street(4) + 1;
                        array_ave(4) = array_ave(4) + 1;
                        matrix_mile(4) = matrix_mile(4) + 1;
    
                        fprintf("\nYou bought Matrix Mile!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Matrix Mile.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif matrix_mile(3) == 1
            if matrix_mile(6) >= player_1_cash || ...
                    matrix_mile(5) == 5 || matrix_mile(4)...
                    ~= 3 || matrix_mile(3) ~= array_ave(3) ||...
                    matrix_mile(3) ~= scalar_street(3) || ...
                    array_ave(3) ~= scalar_street(3)

                while player_1_action ~= '1'
                    if matrix_mile(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            matrix_mile(6);
    
                        matrix_mile(5) = matrix_mile(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "Matrix Mile!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 12
        fprintf("\nYou landed on Syntax Street!\n\n")
        
        if syntax_street(3) == 2
            player_1_cash = player_1_cash - syntax_street(2);
            player_2_cash = player_2_cash + syntax_street(2);

            fprintf("\nYou owe $%d to Player 2\n\n", syntax_street(2))
            
        elseif syntax_street(3) == 0
            if syntax_street(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif syntax_street(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            syntax_street(1);
    
                        syntax_street(3) = 1;
    
                        syntax_street(4) = syntax_street(4) + 1;
                        logic_lane(4) = logic_lane(4) + 1;
                        runtime_road(4) = runtime_road(4) + 1;
    
                        fprintf("\nYou bought Syntax Street!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Syntax Street.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif syntax_street(3) == 1
            if syntax_street(6) >= player_1_cash || ...
                    syntax_street(5) == 5 || syntax_street(4)...
                    ~= 3 || syntax_street(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3) || ...
                    logic_lane(3) ~= runtime_road(3)

                while player_1_action ~= '1'
                    if syntax_street(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            syntax_street(6);
    
                        syntax_street(5) = syntax_street(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "Syntax Street!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 14
        fprintf("\nYou landed on Logic Lane!\n\n")
        
        if logic_lane(3) == 2
            player_1_cash = player_1_cash - logic_lane(2);
            player_2_cash = player_2_cash + logic_lane(2);

            fprintf("\nYou owe $%d to Player 2\n\n", logic_lane(2))
            
        elseif logic_lane(3) == 0
            if logic_lane(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif logic_lane(3) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            logic_lane(1);
    
                        logic_lane(3) = 1;
    
                        syntax_street(4) = syntax_street(4) + 1;
                        logic_lane(4) = logic_lane(4) + 1;
                        runtime_road(4) = runtime_road(4) + 1;
    
                        fprintf("\nYou bought Logic Lane!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Logic Lane.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif logic_lane(3) == 1
            if logic_lane(6) >= player_1_cash || ...
                    logic_lane(5) == 5 || logic_lane(4)...
                    ~= 3 || syntax_street(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3) || ...
                    logic_lane(3) ~= runtime_road(3)

                while player_1_action ~= '1'
                    if logic_lane(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            logic_lane(6);
    
                        logic_lane(5) = logic_lane(5) + 1;
    
                        property_rents;

                        property_house_spaces;
    
                        fprintf("\nYou bought a house on " + ...
                            "logic Lane!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 15
        fprintf("\nYou landed on Runtime Road!\n\n")
        
        if runtime_road(3) == 2
            player_1_cash = player_1_cash - runtime_road(2);
            player_2_cash = player_2_cash + runtime_road(2);

            fprintf("\nYou owe $%d to Player 2\n\n", runtime_road(2))
            
        elseif runtime_road(3) == 0
            if runtime_road(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif runtime_road(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            runtime_road(1);
    
                        runtime_road(3) = 1;
    
                        syntax_street(4) = syntax_street(4) + 1;
                        logic_lane(4) = logic_lane(4) + 1;
                        runtime_road(4) = runtime_road(4) + 1;
    
                        fprintf("\nYou bought Runtime Road!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Runtime Road.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif runtime_road(3) == 1
            if runtime_road(6) >= player_1_cash || ...
                    runtime_road(5) == 5 || runtime_road(4)...
                    ~= 3 || syntax_street(3) ~= logic_lane(3) ||...
                    syntax_street(3) ~= runtime_road(3) || ...
                    logic_lane(3) ~= runtime_road(3)

                while player_1_action ~= '1'
                    if runtime_road(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            runtime_road(6);
    
                        runtime_road(5) = runtime_road(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Runtime Road!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 17
        fprintf("\nYou landed on Function Way!\n\n")
        
        if function_way(3) == 2
            player_1_cash = player_1_cash - function_way(2);
            player_2_cash = player_2_cash + function_way(2);

            fprintf("\nYou owe $%d to Player 2\n\n", function_way(2))
            
        elseif function_way(3) == 0
            if function_way(3) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif function_way(3) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            function_way(1);
    
                        function_way(3) = 1;
    
                        function_way(4) = function_way(4) + 1;
                        plot_parkway(4) = plot_parkway(4) + 1;
                        file_fairway(4) = file_fairway(4) + 1;
    
                        fprintf("\nYou bought Function Way!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Function Way.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif function_way(3) == 1
            if function_way(6) >= player_1_cash || ...
                    function_way(5) == 5 || function_way(4)...
                    ~= 3 || plot_parkway(3) ~= file_fairway(3) ||...
                    plot_parkway(3) ~= function_way(3) || ...
                    file_fairway(3) ~= function_way(3)

                while player_1_action ~= '1'
                    if function_way(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            function_way(6);
    
                        function_way(5) = function_way(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Function Way!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 19
        fprintf("\nYou landed on Plot Parkway!\n\n")
        
        if plot_parkway(3) == 2
            player_1_cash = player_1_cash - plot_parkway(2);
            player_2_cash = player_2_cash + plot_parkway(2);

            fprintf("\nYou owe $%d to Player 2\n\n", plot_parkway(2))
            
        elseif plot_parkway(3) == 0
            if plot_parkway(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif plot_parkway(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            plot_parkway(1);
    
                        plot_parkway(3) = 1;
    
                        function_way(4) = function_way(4) + 1;
                        plot_parkway(4) = plot_parkway(4) + 1;
                        file_fairway(4) = file_fairway(4) + 1;
    
                        fprintf("\nYou bought Plot Parkway!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Plot Parkway.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif plot_parkway(3) == 1
            if plot_parkway(6) >= player_1_cash || ...
                    plot_parkway(5) == 5 || plot_parkway(4)...
                    ~= 3 || plot_parkway(3) ~= file_fairway(3) ||...
                    plot_parkway(3) ~= function_way(3) || ...
                    file_fairway(3) ~= function_way(3)

                while player_1_action ~= '1'
                    if plot_parkway(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            plot_parkway(6);
    
                        plot_parkway(5) = plot_parkway(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Plot Parkway!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 20
        fprintf("\nYou landed on File Fairway!\n\n")
        
        if file_fairway(3) == 2
            player_1_cash = player_1_cash - file_fairway(2);
            player_2_cash = player_2_cash + file_fairway(2);

            fprintf("\nYou owe $%d to Player 2\n\n", file_fairway(2))
            
        elseif file_fairway(3) == 0
            if file_fairway(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif file_fairway(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            file_fairway(1);
    
                        file_fairway(3) = 1;
    
                        function_way(4) = function_way(4) + 1;
                        plot_parkway(4) = plot_parkway(4) + 1;
                        file_fairway(4) = file_fairway(4) + 1;
    
                        fprintf("\nYou bought File Fairway!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "File Fairway.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif file_fairway(3) == 1
            if file_fairway(6) >= player_1_cash || ...
                    file_fairway(5) == 5 || file_fairway(4)...
                    ~= 3 || plot_parkway(3) ~= file_fairway(3) ||...
                    plot_parkway(3) ~= function_way(3) || ...
                    file_fairway(3) ~= function_way(3)

                while player_1_action ~= '1'
                    if file_fairway(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            file_fairway(6);
    
                        file_fairway(5) = file_fairway(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "File Fairway!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 22
        fprintf("\nYou landed on String Street!\n\n")
        
        if string_street(3) == 2
            player_1_cash = player_1_cash - string_street(2);
            player_2_cash = player_2_cash + string_street(2);

            fprintf("\nYou owe $%d to Player 2\n\n", string_street(2))
            
        elseif string_street(3) == 0
            if string_street(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif string_street(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            string_street(1);
    
                        string_street(3) = 1;
    
                        string_street(4) = string_street(4) + 1;
                        logical_lane(4) = logical_lane(4) + 1;
                        data_drive(4) = data_drive(4) + 1;
    
                        fprintf("\nYou bought String Street!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "String Street.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif string_street(3) == 1
            if string_street(6) >= player_1_cash || ...
                    string_street(5) == 5 || string_street(4)...
                    ~= 3 || logical_lane(3) ~= string_street(3) ||...
                    logical_lane(3) ~= data_drive(3) || ...
                    string_street(3) ~= data_drive(3)

                while player_1_action ~= '1'
                    if string_street(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            string_street(6);
    
                        string_street(5) = string_street(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "String Street!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 24
        fprintf("\nYou landed on Logical Lane!\n\n")
        
        if logical_lane(3) == 2
            player_1_cash = player_1_cash - logical_lane(2);
            player_2_cash = player_2_cash + logical_lane(2);

            fprintf("\nYou owe $%d to Player 2\n\n", logical_lane(2))
            
        elseif logical_lane(3) == 0
            if logical_lane(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif logical_lane(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            logical_lane(1);
    
                        logical_lane(3) = 1;
    
                        string_street(4) = string_street(4) + 1;
                        logical_lane(4) = logical_lane(4) + 1;
                        data_drive(4) = data_drive(4) + 1;
    
                        fprintf("\nYou bought Logical Lane!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Logical Lane.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif logical_lane(3) == 1
            if logical_lane(6) >= player_1_cash || ...
                    logical_lane(5) == 5 || logical_lane(4)...
                    ~= 3 || logical_lane(3) ~= string_street(3) ||...
                    logical_lane(3) ~= data_drive(3) || ...
                    string_street(3) ~= data_drive(3)

                while player_1_action ~= '1'
                    if logical_lane(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            logical_lane(6);
    
                        logical_lane(5) = logical_lane(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Logical Lane!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 25
        fprintf("\nYou landed on Data Drive!\n\n")
        
        if data_drive(3) == 2
            player_1_cash = player_1_cash - data_drive(2);
            player_2_cash = player_2_cash + data_drive(2);

            fprintf("\nYou owe $%d to Player 2\n\n", data_drive(2))
            
        elseif data_drive(3) == 0
            if data_drive(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif data_drive(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            data_drive(1);
    
                        data_drive(3) = 1;
    
                        string_street(4) = string_street(4) + 1;
                        logical_lane(4) = logical_lane(4) + 1;
                        data_drive(4) = data_drive(4) + 1;
    
                        fprintf("\nYou bought Data Drive!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Data Drive.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif data_drive(3) == 1
            if data_drive(6) >= player_1_cash || ...
                    data_drive(5) == 5 || data_drive(4)...
                    ~= 3 || logical_lane(3) ~= string_street(3) ||...
                    logical_lane(3) ~= data_drive(3) || ...
                    string_street(3) ~= data_drive(3)

                while player_1_action ~= '1'
                    if data_drive(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            data_drive(6);
    
                        data_drive(5) = data_drive(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Data Drive!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end
        

    elseif player_1_position == 27
        fprintf("\nYou landed on While Way!\n\n")
        
        if while_way(3) == 2
            player_1_cash = player_1_cash - while_way(2);
            player_2_cash = player_2_cash + while_way(2);

            fprintf("\nYou owe $%d to Player 2\n\n", while_way(2))
            
        elseif while_way(3) == 0
            if while_way(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif while_way(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            while_way(1);
    
                        while_way(3) = 1;
    
                        while_way(4) = while_way(4) + 1;
                        switch_street(4) = switch_street(4) + 1;
                        for_freeway(4) = for_freeway(1) + 1;
    
                        fprintf("\nYou bought While Way!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "While Way.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif while_way(3) == 1
            if while_way(6) >= player_1_cash || ...
                    while_way(5) == 5 || while_way(4)...
                    ~= 3 || switch_street(3) ~= for_freeway(3) ||...
                    switch_street(3) ~= while_way(3) || ...
                    for_freeway(3) ~= while_way(3)

                while player_1_action ~= '1'
                    if while_way(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            while_way(6);
    
                        while_way(5) = while_way(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "While Way!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 28
        fprintf("\nYou landed on Switch Street!\n\n")
        
        if switch_street(3) == 2
            player_1_cash = player_1_cash - switch_street(2);
            player_2_cash = player_2_cash + switch_street(2);

            fprintf("\nYou owe $%d to Player 2\n\n", switch_street(2))
            
        elseif switch_street(3) == 0
            if switch_street(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif switch_street(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            switch_street(1);
    
                        switch_street(3) = 1;
    
                        while_way(4) = while_way(4) + 1;
                        switch_street(4) = switch_street(4) + 1;
                        for_freeway(4) = for_freeway(1) + 1;
    
                        fprintf("\nYou bought Switch Street!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Switch Street.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif switch_street(3) == 1
            if switch_street(6) >= player_1_cash || ...
                    switch_street(5) == 5 || switch_street(4)...
                    ~= 3 || switch_street(3) ~= for_freeway(3) ||...
                    switch_street(3) ~= while_way(3) || ...
                    for_freeway(3) ~= while_way(3)

                while player_1_action ~= '1'
                    if switch_street(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            switch_street(6);
    
                        switch_street(5) = switch_street(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Switch Street!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 30
        fprintf("\nYou landed on For Freeway!\n\n")
        
        if for_freeway(3) == 2
            player_1_cash = player_1_cash - for_freeway(2);
            player_2_cash = player_2_cash + for_freeway(2);

            fprintf("\nYou owe $%d to Player 2\n\n", for_freeway(2))
            
        elseif for_freeway(3) == 0
            if for_freeway(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif for_freeway(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            for_freeway(1);
    
                        for_freeway(3) = 1;
    
                        while_way(4) = while_way(4) + 1;
                        switch_street(4) = switch_street(4) + 1;
                        for_freeway(4) = for_freeway(1) + 1;
    
                        fprintf("\nYou bought For Freeway!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "For Freeway.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif for_freeway(3) == 1
            if for_freeway(6) >= player_1_cash || ...
                    for_freeway(5) == 5 || for_freeway(4)...
                    ~= 3 || switch_street(3) ~= for_freeway(3) ||...
                    switch_street(3) ~= while_way(3) || ...
                    for_freeway(3) ~= while_way(3)

                while player_1_action ~= '1'
                    if for_freeway(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            for_freeway(6);
    
                        for_freeway(5) = for_freeway(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "For Freeway!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 32
        fprintf("\nYou landed on Break Broadway!\n\n")
        
        if break_broadway(3) == 2
            player_1_cash = player_1_cash - break_broadway(2);
            player_2_cash = player_2_cash + break_broadway(2);

            fprintf("\nYou owe $%d to Player 2\n\n", break_broadway(2))
            
        elseif break_broadway(3) == 0
            if break_broadway(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif break_broadway(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            break_broadway(1);
    
                        break_broadway(3) = 1;
    
                        break_broadway(4) = break_broadway(4) + 1;
                        continue_circle(4) = continue_circle(4) + 1;
                        return_road(4) = return_road(4) + 1;

                        fprintf("\nYou bought Break Broadway!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Break Broadway.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif break_broadway(3) == 1
            if break_broadway(6) >= player_1_cash || ...
                    break_broadway(5) == 5 || break_broadway(4)...
                    ~= 3 || ...
                    continue_circle(3) ~= break_broadway(3) || ...
                    continue_circle(3) ~= return_road(3) || ...
                    break_broadway(3) ~= return_road(3)

                while player_1_action ~= '1'
                    if break_broadway(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            break_broadway(6);
    
                        break_broadway(5) = break_broadway(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Break Broadway!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 33
        fprintf("\nYou landed on Continue Circle!\n\n")
        
        if continue_circle(3) == 2
            player_1_cash = player_1_cash - continue_circle(2);
            player_2_cash = player_2_cash + continue_circle(2);

            fprintf("\nYou owe $%d to Player 2\n\n", continue_circle(2))
            
        elseif continue_circle(3) == 0
            if continue_circle(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif continue_circle(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            continue_circle(1);
    
                        continue_circle(3) = 1;
    
                        break_broadway(4) = break_broadway(4) + 1;
                        continue_circle(4) = continue_circle(4) + 1;
                        return_road(4) = return_road(4) + 1;
    
                        fprintf("\nYou bought Continue Circle!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Continue Circle.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif continue_circle(3) == 1
            if continue_circle(6) >= player_1_cash || ...
                    continue_circle(5) == 5 || continue_circle(4)...
                    ~= 3 || ...
                    continue_circle(3) ~= break_broadway(3) || ...
                    continue_circle(3) ~= return_road(3) || ...
                    break_broadway(3) ~= return_road(3)

                while player_1_action ~= '1'
                    if continue_circle(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            continue_circle(6);
    
                        continue_circle(5) = continue_circle(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Continue Circle!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 35
        fprintf("\nYou landed on Return Road!\n\n")
        
        if return_road(3) == 2
            player_1_cash = player_1_cash - return_road(2);
            player_2_cash = player_2_cash + return_road(2);

            fprintf("\nYou owe $%d to Player 2\n\n", return_road(2))
            
        elseif return_road(3) == 0
            if return_road(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif return_road(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prop" + ...
                        "erty\n\t3) Properties\n\t4) Player Sta" + ...
                        "tistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            return_road(1);
    
                        return_road(3) = 1;
    
                        break_broadway(4) = break_broadway(4) + 1;
                        continue_circle(4) = continue_circle(4) + 1;
                        return_road(4) = return_road(4) + 1;
    
                        fprintf("\nYou bought Return Road!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Return Road.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif return_road(3) == 1
            if return_road(6) >= player_1_cash || ...
                    return_road(5) == 5 || return_road(4) ~= 3 || ...
                    continue_circle(3) ~= break_broadway(3) || ...
                    continue_circle(3) ~= return_road(3) || ...
                    break_broadway(3) ~= return_road(3)

                while player_1_action ~= '1'
                    if return_road(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties " + ...
                        "\n\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            return_road(6);
    
                        return_road(5) = return_road(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Return Road!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 38
        fprintf("\nYou landed on Python Park!\n\n")
        
        if python_park(3) == 2
            player_1_cash = player_1_cash - python_park(2);
            player_2_cash = player_2_cash + python_park(2);

            fprintf("\nYou owe $%d to Player 2\n\n", python_park(2))
            
        elseif python_park(3) == 0
            if python_park(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif python_park(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" or ' ...
                            '"4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            python_park(1);
    
                        python_park(3) = 1;
    
                        python_park(4) = python_park(4) + 1;
                        matlab_city(4) = python_park(4) + 1;
    
                        fprintf("\nYou bought Python Park!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Python Park.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif python_park(3) == 1
            if python_park(6) >= player_1_cash || ...
                    python_park(5) == 5 || python_park(4)...
                    ~= 2 || matlab_city(3) ~= python_park(3)

                while player_1_action ~= '1'
                    if python_park(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties \n" + ...
                        "\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - python_park(6);
    
                        python_park(5) = python_park(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Python Park!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 40
        fprintf("\nYou landed on Matlab City!\n\n")
        
        if matlab_city(3) == 2
            player_1_cash = player_1_cash - matlab_city(2);
            player_2_cash = player_2_cash + matlab_city(2);

            fprintf("\nYou owe $%d to Player 2\n\n", matlab_city(2))
            
        elseif matlab_city(3) == 0
            if matlab_city(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif matlab_city(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            matlab_city(1);
    
                        matlab_city(3) = 1;
    
                        python_park(4) = python_park(4) + 1;
                        matlab_city(4) = python_park(4) + 1;
    
                        fprintf("\nYou bought Matlab City!\n\n")
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Matlab City.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif matlab_city(3) == 1
            if matlab_city(6) >= player_1_cash || ...
                    matlab_city(5) == 5 || matlab_city(4)...
                    ~= 2 || matlab_city(3) ~= python_park(3)

                while player_1_action ~= '1'
                    if matlab_city(5) == 5
                        continue
                    end
                    
                    fprintf("\nYou cannot buy a house right now." + ...
                        "\n\nWhat would you like to do:\n")

                    fprintf("\t1) End turn \n\t2) Properties \n" + ...
                        "\t3) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            else
                while player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy House \n\t2) End Turn\n\t" + ...
                        "3) Properties\n\t4) Player Statistics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3"' ...
                            ' or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - matlab_city(6);
    
                        matlab_city(5) = matlab_city(5) + 1;

                        property_house_spaces;
    
                        property_rents;
    
                        fprintf("\nYou bought a house on " + ...
                            "Matlab City!\n\n")
                            
                    elseif player_1_action == '2'
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
        end

    elseif player_1_position == 6
        fprintf("\nYou landed on Defining Railroad!\n\n")
        
        if defining_railroad(3) == 2
            player_1_cash = player_1_cash - defining_railroad(2);
            player_2_cash = player_2_cash + defining_railroad(2);

            fprintf("\nYou owe $%d to Player 2\n\n", defining_railroad(2))
            
        elseif defining_railroad(3) == 0
            if defining_railroad(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif defining_railroad(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            defining_railroad(1);
    
                        defining_railroad(3) = 1;
    
                        fprintf("\nYou bought Defining Railroad!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Defining Railroad.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
            
        elseif defining_railroad(3) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                    %   player action input
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end

    elseif player_1_position == 16
        fprintf("\nYou landed on Inputoutput Railroad!\n\n")
        
        if inputoutput_railroad(3) == 2
            player_1_cash = player_1_cash - inputoutput_railroad(2);
            player_2_cash = player_2_cash + inputoutput_railroad(2);

            fprintf("\nYou owe $%d to Player 2\n\n", ...
                inputoutput_railroad(2))
            
        elseif inputoutput_railroad(3) == 0
            if inputoutput_railroad(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif inputoutput_railroad(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash -...
                            inputoutput_railroad(1);
    
                        inputoutput_railroad(3) = 1;
    
                        fprintf("\nYou bought Inputoutput " + ...
                            "Railroad!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Inputoutput Railroad.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end
            
        elseif inputoutput_railroad(3) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                    %   player action input
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end

    elseif player_1_position == 26
        fprintf("\nYou landed on Algorimth Railroad!\n\n")
        
        if algorithm_railroad(3) == 2
            player_1_cash = player_1_cash - algorithm_railroad(2);
            player_2_cash = player_2_cash + algorithm_railroad(2);

            fprintf("\nYou owe $%d to Player 2\n\n", algorithm_railroad(2))
            
        elseif algorithm_railroad(3) == 0
            if algorithm_railroad(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif algorithm_railroad(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            algorithm_railroad(1);
    
                        algorithm_railroad(3) = 1;
    
                        fprintf("\nYou bought Algorithm Railroad!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Algotithm Railroad.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif algorithm_railroad(3) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                    %   player action input
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end

    elseif player_1_position == 36
        fprintf("\nYou landed on Testing Railroad!\n\n")
        
        if testing_railroad(3) == 2
            player_1_cash = player_1_cash - testing_railroad(2);
            player_2_cash = player_2_cash + testing_railroad(2);

            fprintf("\nYou owe $%d to Player 2\n\n", testing_railroad(2))
            
        elseif testing_railroad(3) == 0
            if testing_railroad(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif testing_railroad(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            testing_railroad(1);
    
                        testing_railroad(3) = 1;
    
                        fprintf("\nYou bought Testing Railroad!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Testing Railroad.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif testing_railroad(3) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end
    
    elseif player_1_position == 13
        fprintf("\nYou landed on Electric Company!\n\n")
        
        if electric_company(2) == 2
            player_1_cash = player_1_cash - sum(dice_roll) *...
                electric_company(3);
            player_2_cash = player_2_cash + sum(dice_roll) *...
                electric_company(3);

            fprintf("\nYou owe $%d to Player 2\n\n", sum(dice_roll) *...
                electric_company(3))
            
        elseif electric_company(2) == 0
            if electric_company(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif electric_company(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if player_1_action == '1'
                        player_1_cash = player_1_cash - ...
                            electric_company(1);
    
                        electric_company(2) = 1;
    
                        fprintf("\nYou bought Electric Company!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Electric Company.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif electric_company(2) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end

    elseif player_1_position == 29
        fprintf("\nYou landed on Water Company!\n\n")
        
        if water_company(2) == 2
            player_1_cash = player_1_cash - sum(dice_roll) * ...
                water_company(3);
            player_2_cash = player_2_cash + sum(dice_roll) *...
                water_company(3);

            fprintf("\nYou owe $%d to Player 2\n\n", sum(dice_roll) *...
                water_company(3))
            
        elseif water_company(2) == 0
            if water_company(1) >= player_1_cash
                fprintf("\nYou cannot afford this property.\n\n" + ...
                    "What would you like to do:\n")
                fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                    "Player Statistics\n\n")
                
                while player_1_action ~= '1'
                    player_1_action = input('Input: ','s');
                    %   player action input
            
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3')
                
                        fprintf('\nPlease type "1" or "2" or "3" \n\n')
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
       
                    if player_1_action == '1'
        
                    elseif player_1_action == '2'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '3'
                        player_statistics;  % Shows the player's statistics
                    end
                end

            elseif water_company(1) < player_1_cash
            
                while player_1_action ~= '1' && player_1_action ~= '2'
                    fprintf("\nWhat would you like to do:\n")
                    fprintf("\t1) Buy Property \n\t2) Pass Prope" + ...
                        "rty\n\t3) Properties\n\t4) Player Stati" + ...
                        "stics\n\n")

                    player_1_action = input('Input: ','s');
                    %   player action input
                
                    while any(player_1_action ~= '1') && ...
                            any(player_1_action~= '2') && ...
                            any(player_1_action ~= '3') && ...
                            any(player_1_action ~= '4')
                
                        fprintf(['\nPlease type "1" or "2" or "3" ' ...
                            'or "4"\n\n'])
                
                        player_1_action = input('Input: ','s');
                        %   player action input
                    end
        
                    if water_company == '1'
                        player_1_cash = player_1_cash - ...
                            water_company(1);
   
                        water_company(2) = 1;
    
                        fprintf("\nYou bought Water Company!\n\n")

                        property_rents;
                            
                    elseif player_1_action == '2'
                        fprintf("\nYou decided not to buy " + ...
                            "Water Company.\n\n")
        
                    elseif player_1_action == '3'
                        Properties;     % Runs the properties file
        
                    elseif player_1_action == '4'
                        player_statistics;  % Shows the player's statistics
                    end
                end
            end

        elseif electric_company(2) == 1
            fprintf("\nWhat would you like to do:\n")
            fprintf("\t1) End turn \n\t2) Properties \n\t3) " + ...
                "Player Statistics\n\n")
            
            while player_1_action ~= '1'
                player_1_action = input('Input: ','s');
                %   player action input
        
                while any(player_1_action ~= '1') && ...
                        any(player_1_action~= '2') && ...
                        any(player_1_action ~= '3')
            
                    fprintf('\nPlease type "1" or "2" or "3" \n\n')
            
                    player_1_action = input('Input: ','s');
                    %   player action input
                end
   
                if player_1_action == '1'
    
                elseif player_1_action == '2'
                    Properties;     % Runs the properties file
    
                elseif player_1_action == '3'
                    player_statistics;  % Shows the player's statistics
                end
            end
        end
    end
end