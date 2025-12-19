function [X_train, y_train, X_test, y_test, ps_y] = data_preparation()
%DATA_PREPARATION Generate dataset sintetik untuk demonstrasi GANN
%   Output: X_train, y_train, X_test, y_test (ternormalisasi)
%           ps_y (parameter scaling untuk denormalisasi)

    fprintf('Generating dataset sintetik...\n');
    
    %% ========== GENERATE DATASET SINTETIK ==========
    
    % Set seed untuk reproduksibilitas
    rng(42);
    
    % Parameter dataset
    n_samples = 500;      % Jumlah data
    n_features = 5;       % Jumlah fitur input
    
    %% Pilihan 1: Regresi Linear dengan Noise
    X = randn(n_samples, n_features);
    y = 2*X(:,1) + 3*X(:,2) - 1.5*X(:,3) + 0.8*X(:,4) + X(:,5) + 2 + 0.5*randn(n_samples, 1);
    
    %% Pilihan 2: Fungsi Non-linear (Uncomment untuk pakai)
    % X = 10 * rand(n_samples, n_features) - 5;  % Range [-5, 5]
    % y = sin(X(:,1)) .* cos(X(:,2)) + 0.5*X(:,3).^2 - X(:,4) + 0.3*randn(n_samples, 1);
    
    %% Pilihan 3: Polynomial (Uncomment untuk pakai)
    % X = 5 * rand(n_samples, n_features);
    % y = X(:,1).^2 + 2*X(:,2).*X(:,3) - 0.5*X(:,4).^3 + X(:,5) + randn(n_samples, 1);
    
    %% Pilihan 4: Friedman Function #1 (Benchmark ML)
    % X = rand(n_samples, n_features);
    % y = 10*sin(pi*X(:,1).*X(:,2)) + 20*(X(:,3)-0.5).^2 + 10*X(:,4) + 5*X(:,5) + randn(n_samples, 1);
    
    fprintf('Dataset generated: %d samples, %d features\n', size(X, 1), size(X, 2));
    fprintf('Target function: Linear combination with noise\n');
    
    %% Normalisasi Data ke range [0, 1]
    [X_norm, ps_X] = mapminmax(X', 0, 1);
    X_norm = X_norm';
    [y_norm, ps_y] = mapminmax(y', 0, 1);
    y_norm = y_norm';
    
    %% Split Data (80% Training, 20% Testing)
    cv = cvpartition(size(X_norm, 1), 'HoldOut', 0.2);
    
    X_train = X_norm(training(cv), :);
    y_train = y_norm(training(cv), :);
    X_test = X_norm(test(cv), :);
    y_test = y_norm(test(cv), :);
    
    fprintf('Training set: %d samples\n', size(X_train, 1));
    fprintf('Testing set: %d samples\n', size(X_test, 1));
    
    %% Tampilkan statistik data
    fprintf('\nStatistik Data:\n');
    fprintf('  X - Min: %.4f, Max: %.4f, Mean: %.4f, Std: %.4f\n', ...
            min(X(:)), max(X(:)), mean(X(:)), std(X(:)));
    fprintf('  y - Min: %.4f, Max: %.4f, Mean: %.4f, Std: %.4f\n\n', ...
            min(y), max(y), mean(y), std(y));
    
end