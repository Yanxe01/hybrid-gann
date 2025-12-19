function [child1, child2] = uniformCrossover(parent1, parent2)
%UNIFORMCROSSOVER Uniform Crossover
%   Input: parent1, parent2 - dua individu parent
%   Output: child1, child2 - dua individu offspring

    mask = rand(size(parent1)) > 0.5;
    
    child1 = parent1;
    child2 = parent2;
    
    child1(mask) = parent2(mask);
    child2(mask) = parent1(mask);
    
end