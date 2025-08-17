% this function is totally automated, the hero walks up to the campfire,
% the health refills, if a health boost is in store, an extra heart is
% added, then user walks off screen and next level begins. 

function campfireScene(card_scene, level)
    global hero heroH num_hearts healthMat
    setBackgroundColor(card_scene, 'Camp')

    % this is the same as in bossFight but separate to keep track of everything 
    healthMatI = [
        625, 626 * ones(1, 12), 627;
        657, ones(1, 12), 659;
        689, 690 * ones(1, 12), 691
    ];
    
    % these two will be used later to determine if a new heart should be
    % added
    newHearts = healthMat(level + 1, 1)/2;
    tempOrigHearts = num_hearts;
    
    % every matrix is the same except the "hero" var moves around. Hero is
    % a var because it changes based on the level

    campfire_screen1 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 hero 33 33 35 34 33 137
    ];

    healthMatI(2, 2:1+num_hearts) = heroH;      %current hearts (imported from fight scene using navScreen) added to mat
    tempScene = [campfire_screen1; healthMatI]; %tempScene mat initialized as combination of camp scene and health
    drawScene(card_scene, tempScene)

    campfire_screen2 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 hero 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)       % pauses so user can watch automation
    tempScene = [campfire_screen2; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen3 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 hero 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen3; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen4 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 hero 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen4; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen5 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 hero 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen5; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen6 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 hero 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen6; healthMatI];
    drawScene(card_scene, tempScene)

    % this loop holds the camp scene but increments the health up by half a
    % heart until full

    for i = 1:length(heroH)
        if heroH(i) == 731 && i < length(heroH)
            % do nothing

        elseif heroH(i) == 730
            heroH(i) = 731;
            healthMatI(2, 2:1+length(heroH)) = heroH;  
            tempScene = [campfire_screen6; healthMatI];
            drawScene(card_scene, tempScene)
            pause(.3)

        elseif heroH(i) == 729
            heroH(i) = 730;
            healthMatI(2, 2:1+length(heroH)) = heroH;
            tempScene = [campfire_screen6; healthMatI];
            drawScene(card_scene, tempScene)
            pause(.3)
    
            heroH(i) = 731;
            healthMatI(2, 2:1+length(heroH)) = heroH;
            tempScene = [campfire_screen6; healthMatI];
            drawScene(card_scene, tempScene)
            pause(.3)

        end
    end

    % check if new heart is to be added and award if so
    if newHearts > tempOrigHearts
            heroH(end + 1) = 731;
            healthMatI(2, 2:1+length(heroH)) = heroH; 
            tempScene = [campfire_screen6; healthMatI];
            drawScene(card_scene, tempScene)
            pause(.3)

    end

    campfire_screen7 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 hero 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen7; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen7and3quarters = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 hero 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen7and3quarters; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen8 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 hero 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen8; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen9 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 hero 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen9; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen10 = [
        36 37 35 36 34 33 33 3 35 34 36 36 37 138;
        34 35 34 34 36 37 33 hero 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen10; healthMatI];
    drawScene(card_scene, tempScene)

    campfire_screen11 = [
        36 37 35 36 34 33 33 hero 35 34 36 36 37 138;
        34 35 34 34 36 37 33 3 33 36 33 34 36 137;
        37 37 1 1 1 1 1 3 1 1 1 1 35 137;
        34 37 1 1 1 1 1 3 1 1 1 35 34 137;
        33 35 1 1 1 1 3 3 3 1 35 168 168 167;
        34 35 1 1 1 1 3 335 3 1 37 34 33 137;
        37 33 1 1 1 1 3 3 3 1 1 1 36 139;
        35 33 1 1 1 1 1 3 1 1 1 1 33 137;
        34 36 35 37 36 34 35 3 34 35 36 37 33 137;
        34 35 36 33 35 37 33 3 33 33 35 34 33 137
    ];

    pause(.3)
    tempScene = [campfire_screen11; healthMatI];
    drawScene(card_scene, tempScene)
    pause(.7)

end