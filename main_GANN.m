% Konfigurasi GA - 9
% PopSize: 80, Pc: 0.9, Pm: 0.03
% Seleksi: Roulette, Crossover: Uniform, Mutasi: Swap

clc;
clear;
close all;

% Tambahkan folder Functions ke path
addpath('Functions');

fprintf('=== HYBRID GANN OPTIMIZATION ===\n\n');

%% 1. Setup Konfigurasi
[GA_config, NN_config] = config_setup();

%% 2. Persiapan Data
[X_train, y_train, X_test, y_test, ps_y] = data_preparation();

% Update NN config berdasarkan data
NN_config.inputSize = size(X_train, 2);
NN_config.outputSize = size(y_train, 2);
NN_config.nWeights = (NN_config.inputSize + 1) * NN_config.hiddenSize + ...
                     (NN_config.hiddenSize + 1) * NN_config.outputSize;

%% 3. Inisialisasi Populasi
population = -1 + 2 * rand(GA_config.PopSize, NN_config.nWeights);

% Array untuk menyimpan history
bestFitnessHistory = zeros(GA_config.MaxGen, 1);
avgFitnessHistory = zeros(GA_config.MaxGen, 1);
bestIndividual = population(1, :);

%% 4. Loop Algoritma Genetika
fprintf('Memulai optimasi GANN...\n');
fprintf('Populasi: %d, Generasi: %d\n\n', GA_config.PopSize, GA_config.MaxGen);

for gen = 1:GA_config.MaxGen
    
    %% 4.1 Evaluasi Fitness
    fitness = zeros(GA_config.PopSize, 1);
    for i = 1:GA_config.PopSize
        fitness(i) = evaluateFitness(population(i, :), X_train, y_train, NN_config);
    end
    
    % Simpan statistik
    [bestFitness, bestIdx] = min(fitness);
    avgFitness = mean(fitness);
    bestFitnessHistory(gen) = bestFitness;
    avgFitnessHistory(gen) = avgFitness;
    
    % Update best individual
    if gen == 1 || bestFitness < min(bestFitnessHistory(1:gen-1))
        bestIndividual = population(bestIdx, :);
    end
    
    % Tampilkan progress setiap 10 generasi
    if mod(gen, 10) == 0 || gen == 1
        fprintf('Gen %3d/%3d | Best Fitness: %.6f | Avg Fitness: %.6f\n', ...
                gen, GA_config.MaxGen, bestFitness, avgFitness);
    end
    
    %% 4.2 Seleksi - Roulette Wheel
    fitnessInv = 1 ./ (fitness + 1e-10);
    selectionProb = fitnessInv / sum(fitnessInv);
    
    selectedPopulation = zeros(size(population));
    for i = 1:GA_config.PopSize
        selectedPopulation(i, :) = rouletteSelection(population, selectionProb);
    end
    
    %% 4.3 Crossover - Uniform
    offspring = zeros(size(population));
    for i = 1:2:GA_config.PopSize
        if rand < GA_config.Pc && i < GA_config.PopSize
            [offspring(i, :), offspring(i+1, :)] = ...
                uniformCrossover(selectedPopulation(i, :), selectedPopulation(i+1, :));
        else
            offspring(i, :) = selectedPopulation(i, :);
            if i < GA_config.PopSize
                offspring(i+1, :) = selectedPopulation(i+1, :);
            end
        end
    end
    
    %% 4.4 Mutasi - Swap
    for i = 1:GA_config.PopSize
        if rand < GA_config.Pm
            offspring(i, :) = swapMutation(offspring(i, :));
        end
    end
    
    %% 4.5 Elitism - Pertahankan individu terbaik
    population = offspring;
    population(1, :) = bestIndividual;
    
end

fprintf('\nOptimasi selesai!\n\n');

%% 5. Evaluasi Model Terbaik
fprintf('=== EVALUASI MODEL ===\n');

[yPred_train, ~] = forwardNN(bestIndividual, X_train, NN_config);
[yPred_test, ~] = forwardNN(bestIndividual, X_test, NN_config);

% Denormalisasi
yPred_train = mapminmax('reverse', yPred_train', ps_y)';
yPred_test = mapminmax('reverse', yPred_test', ps_y)';
y_train_orig = mapminmax('reverse', y_train', ps_y)';
y_test_orig = mapminmax('reverse', y_test', ps_y)';

% Hitung metrik
MSE_train = mean((y_train_orig - yPred_train).^2);
MSE_test = mean((y_test_orig - yPred_test).^2);
RMSE_train = sqrt(MSE_train);
RMSE_test = sqrt(MSE_test);
MAE_train = mean(abs(y_train_orig - yPred_train));
MAE_test = mean(abs(y_test_orig - yPred_test));

R2_train = 1 - sum((y_train_orig - yPred_train).^2) / sum((y_train_orig - mean(y_train_orig)).^2);
R2_test = 1 - sum((y_test_orig - yPred_test).^2) / sum((y_test_orig - mean(y_test_orig)).^2);

% Tampilkan hasil
fprintf('TRAINING SET:\n');
fprintf('  MSE    : %.4f\n', MSE_train);
fprintf('  RMSE  : %.4f\n', RMSE_train);
fprintf('  MAE   : %.4f\n', MAE_train);
fprintf('  R²    : %.4f\n\n', R2_train);

fprintf('TESTING SET:\n');
fprintf('  MSE   : %.4f\n', MSE_test);
fprintf('  RMSE  : %.4f\n', RMSE_test);
fprintf('  MAE   : %.4f\n', MAE_test);
fprintf('  R²    : %.4f\n\n', R2_test);

%% 6. Visualisasi
visualization(bestFitnessHistory, avgFitnessHistory, ...
              y_train_orig, yPred_train, y_test_orig, yPred_test, GA_config);

%% 7. Simpan Model
save('GANN_model.mat', 'bestIndividual', 'NN_config', 'ps_y', ...
     'MSE_test', 'RMSE_test', 'MAE_test', 'R2_test');
fprintf('Model tersimpan: GANN_model.mat\n');