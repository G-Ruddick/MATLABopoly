%% Resetting the game (no cheating buddy)

clear
%   clearing the values of EVERYTHING

Map_Open_1 = fopen('Monopoly_Map_empty.txt', 'r');
Original_map = fscanf(Map_Open_1, '%c', [1,inf]);
fclose(Map_Open_1);
%   opening the default map layout and scanning it

Map_Open_2 = fopen("Monopoly_Map.txt", "w");
fprintf(Map_Open_2,"%c", Original_map);
fclose(Map_Open_2);
%   resetting the map memory

Map_Open_3 = fopen("Monopoly_Map_display.txt", "w");
fprintf(Map_Open_3,"%c", Original_map);
fclose(Map_Open_3);
%   resetting the map display

open("Monopoly_Map_display.txt");
%   opening the map

player_1_cash = 1500;
player_2_cash = 1500;
%   resetting the players' cash

player_1_position = 1;
player_2_position = 1;
%   resetting the players' position

player_1_GOoJ = 0;
player_2_GOoJ = 0;
%   Resetting the players' number of GOOJ cards

%% Opening the files for use

addpath("Properties\")
addpath("Functions_Folder\")
addpath("Special_Spaces\")
addpath("Player_Turns\")
%   creating a pathway for each folder

property_spaces;
%   updating the players' position on the board

property_values;
%   resetting all properties values

%% Playing The Game!!!

while player_1_cash > 0 && player_2_cash > 0
    open("Monopoly_Map_display.txt");

    fprintf("\nIt is Player 1's Turn!\n\n")

    player_1_turn;
    %   running player 1's turn

    close
    %   closing any open plots

    while dice_roll(1) == dice_roll(2) && player_2_position ~= 100
        fprintf("\nYou Rolled Doubles!\n")

        player_1_turn;
        %   running player 1's turn

        close
        %   closing any open plots
    end
    % while the players have rolled doubles go again

    property_spaces;
    %   updating the player's position

    fprintf("\nYou decided to end your turn.\n\n\n")

    fprintf("\n================================================\n")

    fprintf("\nIt is Player 2's Turn!\n\n")

    player_2_turn;
    %   running player 2's turn

        while dice_roll(1) == dice_roll(2) && player_2_position ~= 100
            fprintf("\nPlayer 2 Rolled Doubles!\n")
            player_2_turn;
            %   running player 2's turn
        end

        property_spaces;
        %   updating the player's position

    fprintf("\nPlayer 2 ended their turn.\n\n\n")

    fprintf("\n================================================\n")
end
%   while either player has cash, the game continues to play

%% winning the game 

if player_1_cash <= 0
    fprintf("\n\n================================================\n")
    fprintf("You Lost the game of MATLABOPOLY")
    fprintf("\n================================================\n")
end
%   if player 1 has no cash, they lost

if player_2_cash <= 0
    fprintf("\n\n================================================\n")
    fprintf("You Won the game of MATLABOPOLY")
    fprintf("\n================================================\n")
end
%   if player 2 has no cash, they lost