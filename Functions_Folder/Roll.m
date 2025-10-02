% Dice Function

function [dice_roll] = Roll()
%   Inputs:     None
%   Outputs:    dice_roll

dice1 = randi(6);
dice2 = randi(6);
%   generating 2d6 random dice rolls

dice_roll = [dice1, dice2];
%   creating an array of the 2 dice rolls

fprintf("\nYou Rolled a %d and a %d.\n\n", dice_roll)
%   displaying the results

end
