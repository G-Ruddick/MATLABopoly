% Remove Piece

fid = fopen('Monopoly_Map.txt', 'r');
text = fscanf(fid, '%c', [1,inf]);
fclose(fid);
%   Opening the map memory and reading the text and saving it

text(34276 : 34280) = '     ';
text(33986 : 33990) = '     ';
text(33962 : 33966) = '     ';
text(33938 : 33942) = '     ';
text(33914 : 33918) = '     ';
text(33890 : 33894) = '     ';
text(33866 : 33870) = '     ';
text(33842 : 33846) = '     ';
text(33818 : 33822) = '     ';
text(33794 : 33798) = '     ';
text(33502 : 33506) = '     ';
text(30579 : 30583) = '     ';
text(27389 : 27393) = '     ';
text(24199 : 24203) = '     ';
text(21009 : 21013) = '     ';
text(17819: 17823) = '     ';
text(14629 : 14633) = '     ';
text(11439 : 11443) = '     ';
text(8249 : 8253) = '     ';
text(5059 : 5063) = '     ';
text(1602 : 1606) = '     ';
text(1892 : 1896) = '     ';
text(1916 : 1920) = '     ';
text(1940 : 1944) = '     ';
text(1964 : 1968) = '     ';
text(1988 : 1992) = '     ';
text(2012 : 2016) = '     ';
text(2036 : 2040) = '     ';
text(2060 : 2064) = '     ';
text(2084 : 2088) = '     ';
text(1310 : 1314) = '     ';
text(5299 : 5303) = '     ';
text(8489 : 8493) = '     ';
text(11679 : 11683) = '     ';
text(14869 : 14873) = '     ';
text(18059 : 18063) = '     ';
text(21249: 21253) = '     ';
text(24439 : 24443) = '     ';
text(27629 : 27633) = '     ';
text(30819 : 30823) = '     ';
text(33248 : 33252) = '     ';
text(34285 : 34289) = '     ';
text(33995 : 33999) = '     ';
text(33971 : 33975) = '     ';
text(33947 : 33951) = '     ';
text(33923 : 33927) = '     ';
text(33899 : 33903) = '     ';
text(33875 : 33879) = '     ';
text(33851 : 33855) = '     ';
text(33827 : 33831) = '     ';
text(33803 : 33807) = '     ';
text(34311 : 34315) = '     ';
text(30588 : 30592) = '     ';
text(27398 : 27402) = '     ';
text(24208 : 24212) = '     ';
text(21018 : 21022) = '     ';
text(17828 : 17832) = '     ';
text(14638 : 14642) = '     ';
text(11448 : 11452) = '     ';
text(8258 : 8262) = '     ';
text(5068 : 5072) = '     ';
text(1611 : 1615) = '     ';
text(1901 : 1905) = '     ';
text(1925 : 1929) = '     ';
text(1949 : 1953) = '     ';
text(1973 : 1977) = '     ';
text(1997 : 2001) = '     ';
text(2021 : 2025) = '     ';
text(2045 : 2049) = '     ';
text(2069 : 2073) = '     ';
text(2093 : 2097) = '     ';
text(1319 : 1323) = '     ';
text(5308 : 5312) = '     ';
text(8498 : 8502) = '     ';
text(11688 : 11692) = '     ';
text(14878 : 14882) = '     ';
text(18068 : 18072) = '     ';
text(21258 : 21262) = '     ';
text(24448 : 24452) = '     ';
text(27638 : 27642) = '     ';
text(30828 : 30832) = '     ';
text(33514 : 33518) = '     ';
%   Replacing all piece spaces with empty spaces

fid = fopen("Monopoly_Map.txt", "w");
fprintf(fid,"%c", text);
fclose(fid);    
%   writing on the map the changes made above

%% Place Piece
fid = fopen('Monopoly_Map.txt', 'r');

if player_1_position == 1
    text(34276 : 34280) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 2
    text(33986 : 33990) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 3
    text(33962 : 33966) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 4
    text(33938 : 33942) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 5
    text(33914 : 33918) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 6
    text(33890 : 33894) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 7
    text(33866 : 33870) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 8
    text(33842 : 33846) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 9
    text(33818 : 33822) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 10
    text(33794 : 33798) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 11
    text(33502 : 33506) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 12
    text(30579 : 30583) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 13
    text(27389 : 27393) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 14
    text(24199 : 24203) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 15
    text(21009 : 21013) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 16
    text(17819: 17823) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 17
    text(14629 : 14633) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 18
    text(11439 : 11443) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 19
    text(8249 : 8253) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 20
    text(5059 : 5063) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 21
    text(1602 : 1606) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 22
    text(1892 : 1896) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 23
    text(1916 : 1920) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 24
    text(1940 : 1944) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 25
    text(1964 : 1968) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 26
    text(1988 : 1992) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 27
    text(2012 : 2016) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 28
    text(2036 : 2040) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 29
    text(2060 : 2064) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 30
   text(2084 : 2088) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 31
    text(1310 : 1314) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 32
    text(5299 : 5303) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 33
    text(8489 : 8493) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 34
    text(11679 : 11683) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 35
    text(14869 : 14873) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 36
    text(18059 : 18063) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 37
    text(21249: 21253) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 38
    text(24439 : 24443) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 39
    text(27629 : 27633) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 40
    text(30819 : 30823) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_1_position == 100
    text(33248 : 33252) = '$[]\_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above
end


%% Player 2 spaces

if player_2_position == 1
    text(34285 : 34289) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 2
    text(33995 : 33999) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 3
    text(33971 : 33975) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 4
    text(33947 : 33951) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 5
    text(33923 : 33927) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 6
    text(33899 : 33903) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 7
    text(33875 : 33879) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 8
    text(33851 : 33855) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 9
    text(33827 : 33831) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 10
    text(33803 : 33807) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 11
    text(34311 : 34315) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 12
    text(30588 : 30592) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 13
    text(27398 : 27402) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 14
    text(24208 : 24212) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 15
    text(21018 : 21022) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 16
    text(17828 : 17832) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 17
    text(14638 : 14642) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 18
    text(11448 : 11452) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 19
    text(8258 : 8262) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 20
    text(5068 : 5072) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 21
    text(1611 : 1615) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 22
    text(1901 : 1905) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 23
    text(1925 : 1929) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 24
    text(1949 : 1953) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 25
    text(1973 : 1977) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 26
    text(1997 : 2001) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 27
    text(2021 : 2025) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 28
    text(2045 : 2049) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 29
    text(2069 : 2073) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 30
    text(2093 : 2097) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 31
    text(1319 : 1323) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 32
    text(5308 : 5312) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 33
    text(8498 : 8502) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 34
    text(11688 : 11692) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 35
    text(14878 : 14882) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 36
    text(18068 : 18072) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 37
    text(21258 : 21262) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 38
    text(24448 : 24452) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 39
    text(27638 : 27642) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 40
    text(30828 : 30832) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);
    %   writing on the map the changes made above

elseif player_2_position == 100
    text(33514 : 33518) = '_|‾|_';
    %   changing the map to have the piece on the specific spot
    
    fid = fopen("Monopoly_Map.txt", "w");
    fprintf(fid,"%c", text);
    fclose(fid);   
    %   writing on the map the changes made above 
end

fid = fopen("Monopoly_Map_display.txt", "w");
fprintf(fid,"%c", text);
fclose(fid);  
%   writing on the display map the changes made above