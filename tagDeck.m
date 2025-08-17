% simple function to tag each card in deck

function tDeck = tagDeck(deck)
    tDeck = [deck, num2cell(ones(size(deck, 1), 1))];
end