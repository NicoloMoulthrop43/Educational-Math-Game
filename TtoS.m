% user defined function for easy text to sprite conversion
% pretty self explanatory 
function sprite_row = TtoS(str)

    str = upper(str);                   % make everything uppercase to avoid confusion
    sprite_row = zeros(1, length(str)); %initialize empty list
    
    for i = 1: length(str)
    char = str(i);

        if char >= 'A' && char <= 'M'
            sprite_row(i) = 980 - double('A') + double(char); % double accesses predetermined number associated with chars A-0
        elseif char >= 'N' && char <= 'Z'
            sprite_row(i) = 1012 - double('N') + double(char);
        elseif char >= '0' && char <= '9'
            sprite_row(i) = 948 - double('0') + double(char);
        elseif char == "?"
            sprite_row(i) = 822;
        elseif char == "."
            sprite_row(i) = 959;
        elseif char == ':'
            sprite_row(i) = 958;
        elseif char == '!'
            sprite_row(i) = 820;
        elseif char == '→'
            sprite_row(i) = 702;
        elseif char == '+'
            sprite_row(i) = 145;
        elseif char == '-'
            sprite_row(i) = 500;
        elseif char == '*'
            sprite_row(i) = 825;
        elseif char == '/'
            sprite_row(i) = 801;
        else
            sprite_row(i) = 1;
        end
    end
end