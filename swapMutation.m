function mutated = swapMutation(individual)
%SWAPMUTATION Swap Mutation - menukar dua gen secara acak
%   Input: individual - kromosom
%   Output: mutated - kromosom hasil mutasi

    mutated = individual;
    
    % Pilih 2 posisi acak untuk ditukar
    idx = randperm(length(individual), 2);
    
    % Tukar nilai
    temp = mutated(idx(1));
    mutated(idx(1)) = mutated(idx(2));
    mutated(idx(2)) = temp;
    
end