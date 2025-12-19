function [GA_config, NN_config] = config_setup()
%CONFIG_SETUP Setup konfigurasi untuk GA dan NN
%   Mengembalikan struktur konfigurasi GA dan NN

    %% Konfigurasi Genetic Algorithm
    GA_config.PopSize = 80;          % Ukuran populasi
    GA_config.Pc = 0.9;              % Probabilitas crossover
    GA_config.Pm = 0.03;             % Probabilitas mutasi
    GA_config.MaxGen = 200;          % Maksimum generasi
    GA_config.Selection = 'Roulette'; % Metode seleksi
    GA_config.Crossover = 'Uniform';  % Metode crossover
    GA_config.Mutation = 'Swap';      % Metode mutasi
    
    %% Konfigurasi Neural Network
    NN_config.hiddenSize = 10;       % Jumlah neuron hidden layer
    NN_config.inputSize = 0;         % Akan diupdate dari data
    NN_config.outputSize = 0;        % Akan diupdate dari data
    NN_config.nWeights = 0;          % Akan diupdate dari data
    
    fprintf('Konfigurasi berhasil dibuat\n');
    fprintf('GA - PopSize: %d, Pc: %.2f, Pm: %.3f, MaxGen: %d\n', ...
            GA_config.PopSize, GA_config.Pc, GA_config.Pm, GA_config.MaxGen);
    fprintf('NN - Hidden Neurons: %d\n\n', NN_config.hiddenSize);
    
end