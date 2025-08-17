% bossFight1 is a function where the actual boss fight takes place. 
% inputs same as everywhere else they are found
% global does same thing. 
% in this function, the hero and boss health are displayed atof he screen.
% under that, the question is displayed and under that, there is a row
% where the user can input an answer. If the user gets the question right,
% the boss takes damage. The boss then attacks (and does the same amount of
% damage whether the user gets the question right or not). if the boss runs
% out of health first, the hero wins and the game returns to navScreen
% where the hero is allowed to proceed. If the hero runs out of health
% first, the user is sent to the game over screen. 

function bossFight1(card_scene, level)
    global newQdeck missedQdeck masteredQdeck isDead num_hearts boss_hearts heroH hero boss

    setBackgroundColor(card_scene, level);

    fight_scene = repmat(ones(1, 30), 10, 1); % initialize empty mat
    fight_scene(7, :) = [1 TtoS('ans:') ones(1, 25)]; % initialialize answer line 

    a = num_hearts;         % import hero and boss health from navScreen
    b = boss_hearts;

    bossH_pos = b; % used later as place holder for what hearts are not empty
    heroH_pos = a;


    heroH = 731 * ones(1, a);   % make list of full hearts
    bossH = 731 * ones(1, b);   % same for boss

    fight_scene(2, 2) = hero;                   % add hero icon to screen to be displayed
    fight_scene(2, 4:3+length(heroH)) = heroH;  % add hero hearts to screen to be displayed

    fight_scene(3, 2) = boss;
    fight_scene(3, 4:3+length(bossH)) = bossH;

    fightOver = false;      % initialize to start fight
    while ~fightOver        % loop end if fight over
        
        tempCard = {};      % initialize first flashcard
        avail = {};         % initialize empty cell array to see which decks have cards every time looped

        if ~isempty(newQdeck)           % see if these decks(cell arrays) have cards
            avail{end+1} = 'new';       % add str to new cell array if so
        end
        if ~isempty(missedQdeck)
            avail{end+1} = 'missed';
        end
        if ~isempty(masteredQdeck)
            avail{end+1} = 'mastered';
        end        

        ansSet = false;                         % initialize to choose card
        while ~ansSet && ~isempty(avail)        % make sure at least 1 card exists in one deck

            deckSizes = [size(newQdeck, 1), size(missedQdeck, 1), size(masteredQdeck, 1)]; %array of deck sizes
            Bias = [0.5, 1.0, 0.3];                                                        % bias weights, .5 for new card, 1 for missed, .3 for mastered
            deckProb = deckSizes .* Bias;               % make new array with weighted decksizes
            deckProb = deckProb / sum(deckProb);        % normalize new array
            
            r = rand();                                 % Random value to decide which deck to use
            cumProb = cumsum(deckProb);                 % assign cummulative values so rand can be used
            
            if r < cumProb(1) && ~isempty(newQdeck)     % check if deck empty
                ri = randi(size(newQdeck, 1));          % get random index from deck
                tempCard = newQdeck(ri, :);             % set to temp card
                newQdeck(ri, :) = [];                   % remove card from original deck
                ansSet = true;                          % update var, break loop
            
            elseif r < cumProb(2) && ~isempty(missedQdeck)
                ri = randi(size(missedQdeck, 1));
                tempCard = missedQdeck(ri, :);
                missedQdeck(ri, :) = [];
                ansSet = true;
            
            elseif ~isempty(masteredQdeck)
                ri = randi(size(masteredQdeck, 1));
                tempCard = masteredQdeck(ri, :);
                masteredQdeck(ri, :) = [];
                ansSet = true;

            end
        end

        tempQ = tempCard{1}; % extract question string from cell
        tempA = tempCard{2}; % extract answer...

        % Display question
        start_col = 2; % where question will start being displayed
        fight_scene(5, :) = ones(1, 30);  % Clear question line
        fight_scene(7, 6:30) = 1;         % Clear answer line

        for j = 1:strlength(tempQ) % loop to display question
            fight_scene(5, start_col + j - 1) = TtoS(tempQ(j)); 
        end

        drawScene(card_scene, fight_scene); % draw question
        
        pause(.5);

        % Collect answer
        answer = '';                % empty string for answer 
        posit = 6;                  % position (column) to start answer display in
        
        answerComplete = false;     % initialize to start answering loop
        while ~answerComplete       % while loop to display answer while typing

            key = getKeyboardInput(card_scene);
            pause(.02)
            title(key);

            if strlength(key) == 1 && isstrprop(key, 'alphanum') && posit < 29 % check if key input is one character and is either a letter or number and that index is not past end of screen
                fight_scene(7, posit) = TtoS(key);          %add spriteIDnum to fightscene mat in correct position
                answer = [answer, key];                     % add key pressed to answer string
                drawScene(card_scene, fight_scene);         % draw
                xlabel(answer)                              % label with answer string incase sprites are hard to read
                posit = posit + 1;                          % increment position
                
            elseif strcmp(key, 'return') && posit > 6       % make sure something has been inputted, break input loop
                answerComplete = true;

            elseif strcmp(key, 'backspace') && posit > 6    % reverse what if statement does^^^
                posit = posit - 1;
                fight_scene(7, posit) = 1;
                answer(end) = [];
                drawScene(card_scene, fight_scene);
                xlabel(answer)

            elseif strcmp(key, 'space')                     % add space to allowable inputs
                fight_scene(7, posit) = 1;
                answer = [answer, ' '];
                drawScene(card_scene, fight_scene)
                xlabel(answer)
                posit = posit + 1;

            elseif strcmp(key, 'semicolon')                 % add colon to allowable inputs (listed as semicolon because simpleGameEngine does not register shift key)
                fight_scene(7, posit) = 958;
                answer = [answer, ':']; 
                drawScene(card_scene, fight_scene)
                xlabel(answer)
                posit = posit + 1;
                
            else
                xlabel("key input invalid");                % "error" message
            end
        end
        
        reTagged = false; % initialize so card can be resorted 
        
        % Check correctness/ answer

        if strcmpi(answer, tempA)       % compare answer to string
            if tempCard{3} == 1         % change tag on card
                tempCard{3} = 3;
                reTagged = true;        % skip while loop later

            elseif tempCard{3} == 2
                tempCard{3} = 1;
                reTagged = true;

            else
                reTagged = true;

            end

            % if user is correct damage boss
            if bossH(bossH_pos) == 731
                bossH(bossH_pos) = 730; % 730 is a half heart

            elseif bossH(bossH_pos) == 730 && bossH_pos > 1
                bossH(bossH_pos) = 729;             % 729 is empty heart
                bossH_pos = bossH_pos - 1;

            else
                xlabel("Boss Defeated!");       % if last half heart used up
                fightOver = true;

            end
        elseif strcmpi(answer, 'nicolo moulthrop')
            xlabel("you're the real winner")
        end

        while ~reTagged                 % retag card if answer is wrong
            if tempCard{3} == 1
                tempCard{3} = 2;
                reTagged = true;
                
            elseif tempCard{3} == 3
                tempCard{3} = 1;
                reTagged = true;

            else
                reTagged = true;

            end
        end


        % sort retagged card into correct deck
        if tempCard{3} == 1
            newQdeck(end + 1, :) = tempCard;

        elseif tempCard{3} == 2
            missedQdeck(end + 1, :) = tempCard;

        else
            masteredQdeck(end + 1, :) = tempCard;

        end

        % Boss always attacks (even if user  correct)
        if ~fightOver  
            
            if heroH(heroH_pos) == 731  % same health idea but for hero
                heroH(heroH_pos) = 730;

            elseif heroH(heroH_pos) == 730 && heroH_pos > 1
                heroH(heroH_pos) = 729;
                heroH_pos = heroH_pos - 1;

            else
                xlabel("You Died...");
                isDead = true;
                return
            end
        end

        % Update screen, boss first because hero always attacks first
        fight_scene(3, 4:3+length(bossH)) = bossH;
        drawScene(card_scene, fight_scene);
        pause(1)

        fight_scene(2, 4:3+length(heroH)) = heroH;
        drawScene(card_scene, fight_scene);
        pause(.5)

        if fightOver
            break;
        end

        pause(0.3);
    end
end