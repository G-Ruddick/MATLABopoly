chance_space = randi([1 18]);
%   generating a random number 

switch chance_space
    case 1
        fprintf("\n\tINFINITE LOOP!\n\tGO TO JAIL\n\n")
        %   if selected, it will send the player to jail
    
    case 2
        fprintf("\n\tThe code runs as intended.\n")
        fprintf("\tRecieve a get out of jail free card\n\n")
        %   increases their GOOJ number
    
    case {3 4 5}
        money_recieve = randi([10, 150]);
        fprintf("\n\tRecieve $%d\n\n", money_recieve)
        %   gives the player a random amount of money

    case {6 7 8}
        money_recieve = randi([10, 150]);
        fprintf("\n\tYou recieve $%d from the other player\n\n", ...
            money_recieve)
        %   gives the player a random amount of money from the other player

    case { 9 10 11}
        money_recieve = -randi([10, 150]);
        fprintf("\n\tLoose $%d\n\n", -money_recieve)
        %   the player looses a random amount of money

    case {12 13 14}
        money_recieve = -randi([10, 150]);
        fprintf("\n\tGive the other player $%d\n\n", -money_recieve)
        %   the player gives a random amount of money to the other player

    case 15
        fprintf("\n\tAdvance to go!\n\tCollect $200\n\n") 
        %   moves the player to go

    case 16
        fprintf("\n\tAdvance to go!\n\tDo not collect $200\n\n")
        %   moves the player to go

    case {17 18}
        movement = randi([2, 39]);
        while movement == 3 || movement ==5  || movement ==8  ||...
            movement ==11  || movement ==18  || movement ==21  ||...
            movement ==23  || movement ==31  || movement ==34  ||...
            movement == 37 || movement ==39
            
            movement = randi([2, 39]);
        end
        %   moves the player to a random PROPERTY

        fprintf("\n\tMove to space %d\n\n", movement)
end