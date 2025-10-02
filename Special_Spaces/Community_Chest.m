comminity_chest_space = randi([1 9]);
%   generates a random number to choose what happens

switch comminity_chest_space
    case {1 2}
        fprintf("\n\tThe code runs as intended.\n")
        fprintf("\tRecieve a get out of jail free card\n\n")
        %   player's GOOJ number increases
    
    case {3 4 5 6}
        money_recieve = randi([10, 150]);
        fprintf("\n\tRecieve $%d\n\n", money_recieve)
        %   player receives a random amount of money

    case 7
        money_recieve = -randi([10, 150]);
        fprintf("\n\tLoose $%d\n\n", -money_recieve)
        %   player looses a random amount of money
        %   this one is more rare because community chest should usually be
            %   good

    case {8 9}
        fprintf("\n\tAdvance to GO!\n\tCollect $200\n\n") 
        %   move the player to GO
end