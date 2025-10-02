%% Displaying the Values

fprintf("\nYou have $%d\n", player_1_cash)
fprintf("You have %d Get Out of Jail Free Cards\n\n", ...
    player_1_GOoJ)
%   printing player 1's cash and number of GOOJ cards

fprintf("Player 2 has $%d\n", player_2_cash)
fprintf("Player 2 has %d Get Out of Jail Free Cards\n\n", ...
    player_2_GOoJ)
%   printing player 2's cash and number of GOOJ cards

%% Plotting the Values

barplot = bar([player_1_cash, player_2_cash], 'g');
%   creating the plot of the 2 player's cash

if player_1_cash > player_2_cash
    ylim([0, player_1_cash * 2])
    %   if player 1's cash is greater, use it as a scale reference

else 
    ylim([0, player_2_cash * 2])
    %   if player 2's cash is greater, use it as a scale reference
end

players = {'Player 1'; 'Player 2'};
set(gca, 'xticklabel', players)
%   creating the labels for each bar and inputting them

set(gca,'Color','#0072BD')
%   setting the background color for ascetics

title("Player Cash")
ylabel("$$ Cash $$")
%   labeling the plot