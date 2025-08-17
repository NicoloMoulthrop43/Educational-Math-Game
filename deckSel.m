% this function builds decks/ initiates the chosen deck 
% 


function deckSet = deckSel(deck)

    deck1 = {
        'Ethene → Ethanol',                     'H2O H2SO4 sol: H2O';
        '1 Alcohol → Aldehyde',                 'PCC sol: CH2Cl2';
        '2 Alcohol → Ketone',                   'CrO3 H2SO4 sol: ace';
        'Alkene → Alkyl Bromide',               'HBr sol: none';
        'Alkyne → Cis Alkene',                  'H2 Lindlar sol: EtOH';
        'Alkyne → Trans Alkene',                'Na NH3 sol: NH3';
        'Ketone → 2 Alcohol',                   'NaBH4 sol: EtOH';
        'Aldehyde → 1 Alcohol',                 'NaBH4 sol: EtOH';
        'Alkyl Halide → Alcohol',               'NaOH sol: H2O';
        'Alcohol → Alkyl Halide',               'SOCl2 sol: pyr';
        'Benzene → Nitrobenzene',               'HNO3 H2SO4 sol: acid';
        'Nitrobenzene → Aniline',               'Sn HCl sol: EtOH';
        'Alkene → Diol',                        'OsO4 sol: pyr';
        'Alkene → Epoxide',                     'mCPBA sol: CH2Cl2';
        'Epoxide → Trans Diol',                 'H2SO4 sol: H2O';
        'Carboxylic Acid → Ester',              'ROH HCl sol: ROH';
        'Ester → Acid + Alcohol',               'HCl sol: H2O';
        'Alkene → Alkane',                      'H2 Pd/C sol: EtOH';
        'Nitrile → Carboxylic Acid',            'HCl heat sol: H2O';
        'Alkene → Alcohol Anti Mark',           'BH3 H2O2 sol: THF';
        'Alkene → Markovnikov Alcohol',         'H2O H2SO4 sol: H2O';
        'Alkyne → Alkene Markov',               'HgSO4 H2SO4 sol: H2O';
        'Alkyl Halide → Nitrile',               'NaCN sol: DMSO';
        'Nitrile → Amine',                      'LiAlH4 sol: ether';
        'Grignard + Ketone → 3 Alc',            'RMgBr sol: ether';
        'Carboxylic Acid → Amide',              'SOCl2 NH3 sol: THF';
        'Alkene → Vicinal Dibromide',           'Br2 sol: CCl4';
        'Alcohol → Alkene',                     'H2SO4 heat sol: none';
        'Alkyne → Tetrahalide',                 'Br2 sol: CCl4';
        'Alkene → Halohydrin',                  'Br2 H2O sol: H2O';
    };


    if deck == 1
        deckSet = deck1;
    elseif deck == 2
        deckSet = buildAddSubDeck();
    elseif deck == 3
        n = 12;
        deckSet = buildMultDivDeck(n);
    elseif deck == 4
        n = 12;
        deckSet = buildDeck4(n);

    end
end

function deck2 = buildAddSubDeck()
    deck2 = cell(200, 2);
    
    for i = 1:200
        r = rand();
        
        if r < 0.5 % addition
            num1 = randi(1000);
            num2 = randi(1000);
            question = sprintf('%d + %d', num1, num2);
            answer = sprintf('%d', num1 + num2);
        else % subtraction
            num1 = randi(1000);
            num2 = randi([1, num1]); % avoid neg nums
            question = sprintf('%d - %d', num1, num2);
            answer = sprintf('%d', num1 - num2);
        end
        
        deck2{i, 1} = question;
        deck2{i, 2} = answer;

    end
end

function deck3 = buildMultDivDeck(n)
    deck3 = cell(n^2, 2);
    
    for i = 1:n^2
        r = rand();
        
        if r < 0.5                          % multiplication
            num1 = randi(n);
            num2 = randi(n);
            question = sprintf('%d * %d', num1, num2);
            answer = sprintf('%d', num1 * num2);
        else                                % division
            num1 = randi(n);
            num2 = randi(n);
            question = sprintf('%d / %d', num1 * num2, num1);
            answer = sprintf('%d', num2);
        end
        
        deck3{i, 1} = question;
        deck3{i, 2} = answer;
    end
end

function deck4 = buildDeck4(n)
    deck2 = buildAddSubDeck();
    deck3 = buildMultDivDeck(n);
    deck4 = [deck2; deck3];
end

    
    
