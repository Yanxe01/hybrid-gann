function y = sigmoid(x)
%SIGMOID Fungsi aktivasi sigmoid
    y = 1 ./ (1 + exp(-x));
    
end