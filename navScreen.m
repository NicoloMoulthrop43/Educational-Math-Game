% Function navScreen does a ton of cool stuff: makes sure user can not walk
% on top of immovable objects, sets hero and boss, sets health, can trigger
% boss fight. User is trapped on screen until boss fight is triggered. 
% navScreen takes card_scene, screen_mat, and level as inputs. Card_scene
% remains the same everywhere that it is called. Screen_mat is the
% background screen that is defined in SDP_Main, the level is the level
% number which is used for a number of things. 

function navScreen(card_scene, screen_mat, level)
    global isDead num_hearts boss_hearts heroH hero boss heroSet healthMat %allows access to these vars everywhere
    
    % walls are "unmovable" objects
    wall = [393 394 395 396 33 34 35 36 37 335 180 69 181 67 68 70 71 98 99 170 141 137 181 648 211 212 213 355 165 161 179 374 417 643 433 434 435 465 497 498 499 467 436 437 495 432 417 120 621 622 366 461 427 80 79 219 189 55 87 588 555 556 455 423 488 456 396 395 394 589];

    % udf explained in SDP_Main
    setBackgroundColor(card_scene, level);

    % initialize health matrix (to be appended to bottom of each level scene)
    healthMatI = [
        625, 626 * ones(1, 12), 627;
        657, ones(1, 12), 659;
        689, 690 * ones(1, 12), 691
    ];

    % loop to turn level names into integers so they can be used later (I
    % did not plan ahead when I started coding)

    if ismember(level, 1:10)
        level = level;

    elseif strcmp(level, 'Camp')
        level = 11;

    elseif strcmp(level, 'Camp1')
        level = 1;

    end
    
    % initialize temporary scene (health appended to bottom of level
    % background)
    temp_scene = [screen_mat; healthMatI]; 

    temp_spr_h = 0;    % save original sprite in to-be-hero position
    temp_spr_b = 0;    % save same for boss

    % hero will change/progress as player gains "experience"
    heroSet = [249; 26; 26; 27; 31; 28; 29; 30; 30; 32; 249]; 
    hero = heroSet(level, 1);

    % bosses randomized to add to replayability 
    bossSet = [90:96, 121:123, 185:191, 218:224, 282:288];
    boss = bossSet(randi(length(bossSet)));
    
    % Exit "doors" will open/appear after boss is defeated, needed to make
    % sure sprite for door not in walls array
    exitDoors = [7; 7; 65; 3; 100; 401; 365; 421; 558; 375];
    
    % dictates hero health in col 1 and boss health in col 2, rows
    % represent levels
    healthMat = [
        10 6;
        12 8;
        12 10;
        14 10;
        14 12;
        16 12;
        16 14;
        18 14;
        18 16;
        20 20;
        0 0
    ];
    
    % initialize boss total health and hero total health
    boss_hearts = healthMat(level, 2) / 2;
    num_hearts = healthMat(level, 1) / 2;

    % temp scene updated to include the number of hearts, repmat makes a
    % matrix of 1 by num hearts and stores 731 at every index (731 is a
    % full heart)
    temp_scene(12, 2:1+num_hearts) = repmat(731, 1, num_hearts);
       
    % place hero, make sure placed in row 10 and not in edge col
    r = 10;
    cols_h = 2:13;

    h_placed = false;
    while ~h_placed
        c = cols_h(randi(length(cols_h)));  % choose random col in 2:13
    
        % Check tile above hero position is NOT a wall
        if ~ismember(temp_scene(r - 1, c), wall)

            % Check surrounding tiles are also valid
            up    = ~ismember(temp_scene(r - 2, c), wall);
            right = ~ismember(temp_scene(r - 1, c + 1), wall);
            left  = ~ismember(temp_scene(r - 1, c - 1), wall);
    
            if up || right || left                  % if hero is able to move...
                temp_spr_h = temp_scene(r, c);      % space where hero will go is saved
                temp_scene(r, c) = hero;            % hero is placed
                h_placed = true;                    % loop is broken
            end
        end
    end

    % place boss (same idea but make sure boss is accessible, boss
    % doesnt move)
    rows_b = 2:4;
    cols_b = 2:13;

    b_placed = false;
    b_no_place = false; % this condition exists to make sure a boss isnt placed on the camp levels

    while ~b_placed && ~b_no_place                  % function to place boss in random position
        if ismember(level, 1:10)
            r_b = rows_b(randi(length(rows_b)));
            c_b = cols_b(randi(length(cols_b)));
            if ~ismember(temp_scene(r_b, c_b), wall) && c_b ~= 8
    
                up = ~ismember(temp_scene(r_b - 1, c_b), wall);
                down = ~ismember(temp_scene(r_b + 1, c_b), wall);
                right = ~ismember(temp_scene(r_b, c_b + 1), wall);
                left = ~ismember(temp_scene(r_b, c_b - 1), wall);
                if up || down || right || left
                    temp_spr_b = temp_scene(r_b, c_b);
                    temp_scene(r_b, c_b) = boss;
                    b_placed = true;
                    
                end
            end
        else
            b_no_place = true;
        end
    end

    drawScene(card_scene, temp_scene);   % draw initial scene
    xlabel("Level- " + string(level));   % label scene with level name

    
    bossTriggered = false;

    if b_no_place == true               % if the boss wasn't placed, skip over elseif loop for boss fight
        bossTriggered = true;
    end

    exit = false;
    while ~exit                 % while loop for navigating each level
        if r == 1 && c == 8     % check if hero is at exit
            exit = true;

        % elif below makes sure boss is not triggered yet and checks if
        % player is adjecent to the boss
        elseif ~bossTriggered && ((r+1 == r_b && c == c_b) || (r-1 == r_b && c == c_b) || (r == r_b && c-1 == c_b) || (r == r_b && c+1 == c_b)) %
            while ~bossTriggered
                bossFight1(card_scene, level)                       % function is user defined, dictates "fight" scene - this is where flashcards are answered
                temp_scene(12, 2:1+num_hearts) = heroH;             % health on navigation screen is updated to the current health post "fight"
                drawScene(card_scene, temp_scene)
                bossTriggered = true;

                if isDead == true
                    return          

                else
                    temp_scene(1, 8) = exitDoors(level);            % turns what was previously a wall into a door so hero can leave level

                end

                temp_scene(r_b, c_b) = temp_spr_b;                  % boss dissapears, spot where boss was reverts
            end

        else
            key = getKeyboardInput(card_scene);             % get keyboard input to navigate screen
            pause(0.02);
            title(key);

            if strcmp(key, 'uparrow') || strcmp(key, 'w')   % check key pressed 
                if ~ismember(temp_scene(r - 1, c), wall)    % make sure position is not in taken by "unmovable" sprite
                    temp_scene(r, c) = temp_spr_h;          % old position reverted to original sprite
                    r = r - 1;                              % row count adjusted
                    temp_spr_h = temp_scene(r, c);          % new position now held by sprite
                    temp_scene(r, c) = hero;                % new scene drawn
                end
            elseif strcmp(key, 'rightarrow') || strcmp(key, 'd')
                if ~ismember(temp_scene(r, c + 1), wall)
                    temp_scene(r, c) = temp_spr_h;
                    c = c + 1;
                    temp_spr_h = temp_scene(r, c);
                    temp_scene(r, c) = hero;
                end
            elseif strcmp(key, 'leftarrow') || strcmp(key, 'a')
                if ~ismember(temp_scene(r, c - 1), wall)
                    temp_scene(r, c) = temp_spr_h;
                    c = c - 1;
                    temp_spr_h = temp_scene(r, c);
                    temp_scene(r, c) = hero;
                end
            elseif strcmp(key, 'downarrow') || strcmp(key, 's')
                if r + 1 <= 10 && ~ismember(temp_scene(r + 1, c), wall) % make sure user is unable to walk off screen/ into health area
                    temp_scene(r, c) = temp_spr_h;
                    r = r + 1;
                    temp_spr_h = temp_scene(r, c);
                    temp_scene(r, c) = hero;
                end
            end

            drawScene(card_scene, temp_scene); 
        end
    end
end