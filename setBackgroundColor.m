% function to help keep track of different background colors so they could
% be accessed at different times. specifier is essentially level name and
% is associated with a row of the colors matrix

function setBackgroundColor(card_scene, specifier)
    if strcmp(specifier, 'Camp')
        specifier = 11;
    elseif strcmp(specifier, 'Congrats')
        specifier = 12;
    elseif strcmp(specifier, 'Camp1')
        specifier = 1;
    elseif strcmp(specifier, 'default')
        specifier = 13;
    elseif strcmp(specifier, 'GameOver')
        specifier = 10;
    end
    
    colors = [
        200 255 200; 
        180 240 180;
        139 153 136;
        140 100 60;
        120 180 120;
        70 70 80;
        50 50 50;
        130 100 70;
        60 40 70;
        20 30 20;
        160 110 60;
        0 0 0;
        245 245 245
    ];

    card_scene.background_color = colors(specifier, :);
end