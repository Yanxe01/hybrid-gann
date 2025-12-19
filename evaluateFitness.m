function fitness = evaluateFitness(weights, X, y, NN_config)
%EVALUATEFITNESS Menghitung fitness (MSE) dari kromosom
%   Input: weights - bobot NN, X - input, y - target, NN_config - konfigurasi
%   Output: fitness - nilai MSE

    [yPred, ~] = forwardNN(weights, X, NN_config);
    fitness = mean((y - yPred).^2); % Mean Squared Error
    
end