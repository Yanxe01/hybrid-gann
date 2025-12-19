function selected = rouletteSelection(population, probabilities)
%ROULETTESELECTION Seleksi Roulette Wheel
%   Input: population - populasi, probabilities - probabilitas seleksi
%   Output: selected - individu terpilih

    cumProb = cumsum(probabilities);
    r = rand;
    idx = find(cumProb >= r, 1, 'first');
    selected = population(idx, :);
    
end