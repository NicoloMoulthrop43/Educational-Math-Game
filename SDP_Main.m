% create a scene using the provided retro cards image, the background is
% set to white and the pixel size is 16x16 w/ 4 zoom
card_scene = simpleGameEngine('retro_pack.png',16,16,4,[245,245,245]);

% create array same size as sprite sheet
sprite_sheet_contents = reshape(1:(32*32), 32, 32)';

% current goal, make all background screens, assign colors and placeholders
% for code to come
global newQdeck missedQdeck masteredQdeck isDead % make vars accessible anywhere

% loops for back to main menu buttons
while (1) % infinite while loop

    isDead = false; % while loop to check if dead, if yes, break, disp death scene
    while ~isDead
    
        back2 = false;    
        while ~back2     % loop for second back to main menu button
            back1 = false;
            while ~back1 % loop for 1st back to main menu button
            
                % Main menu matrix
                main_menu = [
                    19 20 20 20 20 20 20 20 20 20 20 20 20 21;
                    51 1 1 1 1 1 1 1 1 1 1 1 1 53;
                    51 1 992 980 988 1012 1 992 984 1012 1019 1 1 53;
                    51 1 1 1 1 1 1 1 1 1 1 1 1 53;
                    51 1 1 1 1 1 1 1 1 1 1 1 1 53;
                    51 1 TtoS('orgo hard!') 1 53;   
                    51 1 TtoS('AddSub') 1 1 1 1 1 53;
                    51 1 TtoS('MultDiv') 1 1 1 1 53;
                    51 1 TtoS('All Math!') 1 1 53;
                    83 84 84 84 84 84 84 84 84 84 84 84 84 85
                    ];
                
                % TtoS is user defined function that converts a string into
                % a vector array of numbers corresponding to sprite sheet
                % positions for letters

                % draw main menu background
                % setBackgroundColor is another userdefined function that
                % built to keep track of different background colors

                setBackgroundColor(card_scene, 'default')

                %drawScene used to draw scene (won't be commented on in
                %future)
                drawScene(card_scene, main_menu)
                
                % conditioned var so loop not exit unless deck actually clicked
                % conditioned vars will not be commented on in future
                valid_click = false;  
                while ~valid_click
                    [r, c, b] = getMouseInput(card_scene); % wait for mouse input
                
                    if c >= 3 && c <= 12                    % checks to see if in right column range
                        if r == 6                           % checks to see if row matches
                            deckSet = deckSel(1);           % sets deck, calls userdefined function deckSel: see deckSel for explaination of function
                            valid_click = true;             % breaks loop
                        elseif r == 7 && c <= 8
                            deckSet = deckSel(2);
                            valid_click = true;
                        elseif r == 8 && c <= 9
                            deckSet = deckSel(3);
                            valid_click = true;
                        elseif r == 9 && c <= 11
                            deckSet = deckSel(4);
                            valid_click = true;
                        end
                    end
                end
                
                
                % these vars are global so they can be accessed and edited
                % by any function

                % tagDeck is another userdefined function that adds a third
                % column to the cell array of flash cards to help keep
                % track of each card. This third cell in every row stores
                % the integer 1. 

                newQdeck = tagDeck(deckSet); % initialize entire deck as new questions
                missedQdeck = {};
                masteredQdeck = {};
        
        
        
                % Instruction screen matrix
                ins_screen = [
                    ones(1, 34);
                    1, TtoS('You are trying to save the peach'), 1;
                    1, TtoS('from being eaten by the turtle. '), 1;
                    1, TtoS('Answer questions correctly to   '), 1;
                    1, TtoS('deal damage to the enemies. Once'), 1;
                    1, TtoS('an enemy is beaten, chance for  '), 1;
                    1, TtoS('better gear and health regen.   '), 1;
                    1, TtoS('now, Go save the peach!!!       '), 1;
                    ones(1, 34);
                    1, TtoS('click to continue           back'), 1;
                    ones(1, 34)
                    ];
                
                % draw instruction screen and set background
                setBackgroundColor(card_scene, 'default')
                drawScene(card_scene, ins_screen)
                
                % wait for mouse input
                valid_click = false;
                while ~valid_click
                    [r, c, b] = getMouseInput(card_scene);
                
                    if r == 10
                        if 2 <= c && 18 >= c
                            % continue
                            valid_click = true;
                            back1 = true;      % break loop, send back to start (main menu)
                        elseif 22 <= c && 33 >= c
                            % go back
                            valid_click = true;
                        end
                    end
                end
            end
            
            % Transition screen matrix
            transition_screen = [
                19 20 20 20 20 20 20 20 20 20 20 20 20 21;
                51 1 1 1 1 1 1 1 1 1 1 1 1 53;
                51 1 TtoS('ready to') 1 1 1 53;
                51 1 TtoS('begin your') 1 53;
                51 1 TtoS('journey?') 1 1 1 53;
                51 1 1 1 1 1 1 1 1 1 1 1 1 53; 
                51 1 1 1 1 1 1 1 1 1 1 1 1 53;
                51 1 TtoS('yes') 1 1 1 TtoS('menu') 1 53;
                83 84 84 84 84 84 84 84 84 84 84 84 84 85;
            ];
            
            % draw transition screen
            drawScene(card_scene, transition_screen)
            xlabel('Use arrow keys or WASD to move', 'FontName', "courier")
        
            % wait for input
            valid_click = false;
            while ~valid_click
                [r, c, b] = getMouseInput(card_scene);
            
                if r == 8
                    if 3 <= c && 5 >= c
                        % continue to instructions screen
                        valid_click = true;
                        back2 = true;
                    elseif 8 <= c && 11 >= c
                        % back to main menu
                        valid_click = true;
                    end
                end
            end
        end
        
        % campfire screen background matrix
        % this scene is purely to test moving around

        campfire_screen1 = [
            36 37 35 36 34 33 33 3 35 34 36 36 37 37;
            34 35 34 34 36 37 33 3 33 36 33 34 36 33;
            37 37 1 1 1 1 1 3 1 1 1 1 35 36;
            34 37 1 1 1 1 1 3 1 1 1 1 34 33;
            33 35 1 1 1 1 3 3 3 1 1 1 37 37;
            34 35 1 1 1 1 3 335 3 1 1 1 33 33;
            37 33 1 1 1 1 3 3 3 1 1 1 36 36;
            35 33 1 1 1 1 1 3 1 1 1 1 33 35;
            34 36 35 37 36 34 35 3 34 35 36 37 33 36;
            34 35 36 33 35 37 33 3 33 33 35 34 33 34
        ];
        
        % set color and draw scene
        % calls user defined function navScreen
        % navScreen handles moving around, and health, hero, boss initiation 

        navScreen(card_scene, campfire_screen1, 'Camp')
        
        % level 1 matrix
        level1_screen = [
            33 34 33 36 33 33 34 34 33 33 35 33 34 33;
            33 1 1 1 1 1 7 1 1 7 1 1 1 33;
            34 1 1 6 1 1 1 1 1 1 1 1 1 34;
            33 1 1 1 1 1 1 1 1 1 1 1 1 33;
            35 1 1 8 1 1 1 1 1 1 1 1 1 36;
            33 1 1 1 1 1 1 1 1 5 1 1 1 33;
            34 1 8 1 1 1 1 1 1 1 1 1 1 35;
            33 1 7 1 6 1 1 1 1 1 1 8 1 34;
            35 1 1 1 1 1 1 1 1 1 1 1 1 33;
            33 34 33 36 34 35 33 34 33 34 36 33 34 35
        ];
        
        % set background color and scene
        
        navScreen(card_scene, level1_screen, 1)

        if isDead == true % navScreen returns here if user dies so life status is checked and acted on if dead
             break
        end

        % automated user defined function, restores health and initiates
        % new health - see campfireScene for more indepth explaination
        campfireScene(card_scene, 1)
        
        
        %this code structure for level 1 is repeated for the next 9 levels
        %and will not be commented on

        % Matrix for lvl 2
        level2_screen = [
            34 36 33 33 37 35 34 69 35 34 37 35 33 35;
            33 1 1 69 1 1 1 1 1 1 1 1 1 33;
            34 1 1 1 69 69 1 1 1 1 207 1 1 34;
            36 1 1 1 1 1 69 1 1 206 69 210 1 36;
            33 1 180 1 1 1 1 181 1 208 69 210 1 36;
            33 1 180 1 1 1 1 181 1 206 69 209 1 33;
            37 1 180 1 1 1 1 181 1 207 69 209 1 36;
            33 1 180 1 1 69 1 181 1 206 69 208 1 35;
            34 1 1 1 69 1 1 1 1 1 207 1 1 34;
            33 34 35 35 34 33 35 33 35 34 34 37 33 33
        ];
        
        navScreen(card_scene, level2_screen, 2)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 2)

        % lvl 3 background mat
        setBackgroundColor(card_scene, 3)
        level3_screen = [
            67 70 70 70 70 70 70 211 70 71 70 70 71 71;
            67 1 1 1 1 1 1 1 1 1 1 1 1 70;
            67 1 1 1 1 1 1 1 211 1 1 1 1 70;
            67 1 1 1 213 1 1 1 1 1 1 1 1 70;
            67 1 213 1 1 1 1 211 1 1 1 1 1 70;
            67 1 1 1 1 1 1 1 1 1 1 1 1 70;
            67 1 1 1 1 1 1 1 1 1 1 1 1 70;
            67 1 1 1 1 1 1 1 1 1 213 1 1 70;
            67 1 1 1 1 1 1 1 1 1 1 1 1 70;
            67 70 70 71 70 70 70 71 70 70 70 70 70 71
            ];
        
        navScreen(card_scene, level3_screen, 3)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 3)
        
        % lvl 4 background mat
        level4_screen = [
            68 68 68 68 68 68 68 68 68 68 68 68 68 68;
            68 1 1 1 1 1 1 3 1 1 68 1 1 68;
            68 1 648 1 648 1 1 3 1 1 1 68 1 68;
            68 1 1 335 1 1 1 3 1 1 1 1 1 68;
            68 1 648 3 648 1 1 3 1 211 1 1 1 68;
            68 1 3 3 3 3 3 3 1 1 1 1 1 68;
            68 1 1 68 1 1 1 3 1 1 1 211 1 68;
            68 1 1 1 1 1 1 3 1 1 1 1 1 68;
            68 1 1 1 1 1 212 3 1 1 1 1 1 68;
            68 68 68 68 68 68 68 68 68 68 68 68 68 68
        ];
        
        navScreen(card_scene, level4_screen, 4)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 4)

        % lvl 5 background mat
        level5_screen = [
            99 99 99 99 99 99 99 99 99 99 99 99 99 170;
            98 1 1 1 1 1 1 1 1 1 1 1 210 170;
            98 1 1 1 1 1 1 1 1 1 181 1 210 170;
            98 1 1 1 1 206 1 1 1 1 181 1 210 170;
            98 1 1 1 206 141 206 1 1 1 1 1 210 170;
            98 1 1 1 207 137 206 1 1 1 1 1 1 170;
            98 1 1 1 206 137 207 1 1 1 1 1 1 170;
            98 1 1 1 207 137 207 1 1 1 1 181 1 170;
            98 1 1 1 206 137 206 1 1 1 1 1 1 170;
            98 98 98 98 98 137 98 98 98 98 98 98 98 170
        ];

        navScreen(card_scene, level5_screen, 5)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 5)
        
        % lvl 6 background mat
        level6_screen = [
            355 * ones(1, 7) 355 355 355 355 355 355 161;
            417 1 1 52 1 1 1 1 1 1 401 1 1 161;
            417 1 1 1 1 1 52 115 116 1 1 1 1 161;
            417 1 1 1 1 1 1 147 148 1 1 401 1 161;
            417 1 643 1 401 1 1 1 52 1 1 165 1 161;
            417 1 643 1 1 1 1 1 1 1 1 161 1 161;
            417 1 643 1 1 52 1 1 1 1 1 161 1 161;
            417 1 643 1 52 1 52 1 1 401 1 161 1 161;
            417 1 1 1 1 1 52 1 1 1 1 161 1 161;
            417 * ones(1, 7) 417 417 417 417 161 179 161
        ];
        
        navScreen(card_scene, level6_screen, 6)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 6)

        % lvl 7 background mat
        level7_screen = [
            433 434 434 434 434 434 434 434 434 434 434 434 434 435;
            465 1 1 1 1 1 1 1 1 1 115 116 1 467;
            465 1 1 115 116 1 1 1 1 1 147 148 1 467;
            465 1 1 147 148 1 1 1 1 1 432 432 432 467;
            465 1 1 1 1 1 495 495 495 1 1 1 1 467;
            465 1 1 1 1 1 1 1 1 1 1 1 1 467;
            465 1 1 1 1 1 1 1 1 1 1 1 1 467;
            465 1 1 1 1 1 1 436 437 437 437 437 437 437;
            465 1 1 1 1 1 1 1 1 1 1 1 1 467;
            497 498 498 498 498 498 498 498 498 498 498 498 498 499
        ];

        navScreen(card_scene, level7_screen, 7)
        if isDead == true
             break
        end
        campfireScene(card_scene, 7)

        % lvl 8 background mat
        level8_screen = [
            417 417 417 417 417 417 417 417 417 428 417 417 417 417;
            417 1 1 1 1 1 397 1 1 428 1 1 1 417;
            417 1 427 427 427 1 429 1 1 428 1 80 120 417;
            417 1 1 1 1 1 1 1 1 428 1 79 1 417;
            417 1 1 1 1 1 1 1 1 428 1 79 1 417;
            417 461 461 461 461 461 1 1 1 428 1 79 1 417;
            417 1 1 1 1 1 1 1 1 428 1 79 1 417;
            417 1 621 622 1 1 1 1 1 428 1 79 1 417;
            417 1 621 622 1 1 1 1 1 428 1 79 1 417;
            417 355 355 355 355 355 355 355 355 428 355 120 355 417
        ];

        navScreen(card_scene, level8_screen, 8)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 8)      
        
        % lvl 9 background mat
        level9_screen = [
            555 555 555 556 555 555 587 555 555 555 555 55 555 555;
            555 1 1 1 1 1 1 1 1 1 1 55 189 555;
            555 219 1 1 481 1 1 1 1 1 1 55 483 555;
            555 1 1 1 1 1 1 1 1 1 1 55 483 555;
            555 483 483 1 1 1 1 1 1 1 1 55 1 555;
            555 189 483 1 1 1 1 1 481 1 1 55 1 555;
            555 483 483 1 1 481 1 1 1 1 1 55 1 555;
            555 1 1 1 1 1 1 1 1 1 1 55 219 555;
            555 205 205 86 86 86 86 86 1 1 1 87 1 555;
            555 555 555 555 555 555 588 588 555 555 555 55 556 555
        ];

        navScreen(card_scene, level9_screen, 9)
        if isDead == true
             break
        end        
        campfireScene(card_scene, 9)
           
        % lvl 10 background mat
        level10_screen = [
            455 455 455 455 455 455 455 455 455 455 455 455 455 455;
            423 1 1 1 1 1 1 1 1 358 358 358 358 423;
            423 811 1 456 456 456 1 1 1 1 1 481 1 423;
            423 811 1 451 1 1 1 1 1 1 481 1 1 423;
            423 811 1 1 1 1 1 1 1 451 1 1 1 423;
            423 811 481 1 1 1 1 1 1 1 1 1 1 423;
            423 811 1 1 450 1 481 1 1 1 451 1 1 423;
            423 811 1 1 1 1 1 1 1 1 1 1 1 423;
            423 1 1 481 393 394 394 395 394 394 396 394 394 589;
            488 374 488 488 589 488 488 589 488 488 589 488 488 488
        ];
          
        navScreen(card_scene, level10_screen, 10)
        if isDead == true
             break
        end        

        % congrats background mat
        congrats_screen = [
            19 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 20 21;
            51 ones(1, 23) 53;
            51 1 TtoS('congratulations!!!') 1 1 1 1 53;
            51 1 TtoS('you have rescued') 1 1 1 1 1 1 53;
            51 1 TtoS('the peach! go enjoy') 1 1 1 53;
            51 1 TtoS('it! hope you') 1 1 1 1 1 1 1 1 1 1 53;
            51 1 TtoS('enjoyed the challenge') 1 53;
            51 ones(1, 23) 53;
            51 1 TtoS('Return to main menu?') 1 1 53;
            83 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 84 85
        ];
        
        setBackgroundColor(card_scene, 'Congrats')
        drawScene(card_scene, congrats_screen)

        valid_click = false;
        while ~valid_click
            [r, c, b] = getMouseInput(card_scene);
            
            if r == 9

                if c > 1 && c < 25
                    valid_click = true;
                    
                end
            end
        end
    end

    % death screen display with loop to allow return to main menu
    if isDead == true
        death_screen = [
            ones(1, 22);
            ones(1, 22);
            1, 451, 451 TtoS('   game over    '), 451, 451, 1;
            ones(1, 22);
            ones(1, 22);
            ones(1, 22);
            ones(1, 22);
            1, TtoS('return to main menu?'), 1;
            ones(1, 22);
            83 * ones(1, 22); 
        ];
    
        setBackgroundColor(card_scene, 'GameOver');  
        drawScene(card_scene, death_screen);

        xlabel('level- GameOver') % xlabel level so bottom reminds game over
    
        valid_click = false;
        while ~valid_click
            [r, c, b] = getMouseInput(card_scene);
            if r == 8
                if c > 1 && c < 22
                    valid_click = true;
                end
            end
        end
    end
end