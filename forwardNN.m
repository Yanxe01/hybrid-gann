function [output, hidden] = forwardNN(weights, X, NN_config)
%FORWARDNN Forward propagation Neural Network
%   Input: weights - bobot NN, X - input data, NN_config - konfigurasi
%   Output: output - prediksi, hidden - nilai hidden layer

    nSamples = size(X, 1);
    
    %% Ekstrak Weights untuk Input -> Hidden Layer
    idx = 1;
    W1_size = (NN_config.inputSize + 1) * NN_config.hiddenSize;
    W1 = reshape(weights(idx:idx+W1_size-1), ...
                 NN_config.inputSize+1, NN_config.hiddenSize);
    
    %% Ekstrak Weights untuk Hidden -> Output Layer
    idx = idx + W1_size;
    W2 = reshape(weights(idx:end), ...
                 NN_config.hiddenSize+1, NN_config.outputSize);
    
    %% Forward Propagation
    % Input -> Hidden Layer
    X_bias = [X, ones(nSamples, 1)];
    hidden = sigmoid(X_bias * W1);
    
    % Hidden -> Output Layer
    hidden_bias = [hidden, ones(nSamples, 1)];
    output = hidden_bias * W2; % Linear activation untuk regresi
    
end