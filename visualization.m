function visualization(bestFitnessHistory, avgFitnessHistory, ...
                       y_train, yPred_train, y_test, yPred_test, GA_config)
%VISUALIZATION Membuat visualisasi hasil GANN
%   Menampilkan konvergensi GA dan prediksi

    figure('Position', [100, 100, 1400, 500]);
    
    %% Plot 1: Konvergensi GA
    subplot(1, 3, 1);
    plot(1:GA_config.MaxGen, bestFitnessHistory, 'b-', 'LineWidth', 2);
    hold on;
    plot(1:GA_config.MaxGen, avgFitnessHistory, 'r--', 'LineWidth', 1.5);
    xlabel('Generasi', 'FontSize', 11);
    ylabel('Fitness (MSE)', 'FontSize', 11);
    title('Konvergensi Algoritma Genetika', 'FontSize', 12, 'FontWeight', 'bold');
    legend('Best Fitness', 'Average Fitness', 'Location', 'best');
    grid on;
    
    %% Plot 2: Prediksi Training
    subplot(1, 3, 2);
    plot(y_train, 'b-o', 'MarkerSize', 4, 'LineWidth', 1.5);
    hold on;
    plot(yPred_train, 'r-x', 'MarkerSize', 4, 'LineWidth', 1.5);
    xlabel('Sample', 'FontSize', 11);
    ylabel('Nilai', 'FontSize', 11);
    title('Prediksi Data Training', 'FontSize', 12, 'FontWeight', 'bold');
    legend('Aktual', 'Prediksi', 'Location', 'best');
    grid on;
    
    %% Plot 3: Prediksi Testing
    subplot(1, 3, 3);
    plot(y_test, 'b-o', 'MarkerSize', 4, 'LineWidth', 1.5);
    hold on;
    plot(yPred_test, 'r-x', 'MarkerSize', 4, 'LineWidth', 1.5);
    xlabel('Sample', 'FontSize', 11);
    ylabel('Nilai', 'FontSize', 11);
    title('Prediksi Data Testing', 'FontSize', 12, 'FontWeight', 'bold');
    legend('Aktual', 'Prediksi', 'Location', 'best');
    grid on;
    
    %% Plot tambahan: Scatter Plot
    figure('Position', [100, 100, 1000, 400]);
    
    subplot(1, 2, 1);
    scatter(y_train, yPred_train, 40, 'filled', 'MarkerFaceAlpha', 0.6);
    hold on;
    plot([min(y_train), max(y_train)], [min(y_train), max(y_train)], 'r--', 'LineWidth', 2);
    xlabel('Nilai Aktual', 'FontSize', 11);
    ylabel('Nilai Prediksi', 'FontSize', 11);
    title('Training: Aktual vs Prediksi', 'FontSize', 12, 'FontWeight', 'bold');
    grid on;
    axis equal;
    
    subplot(1, 2, 2);
    scatter(y_test, yPred_test, 40, 'filled', 'MarkerFaceAlpha', 0.6);
    hold on;
    plot([min(y_test), max(y_test)], [min(y_test), max(y_test)], 'r--', 'LineWidth', 2);
    xlabel('Nilai Aktual', 'FontSize', 11);
    ylabel('Nilai Prediksi', 'FontSize', 11);
    title('Testing: Aktual vs Prediksi', 'FontSize', 12, 'FontWeight', 'bold');
    grid on;
    axis equal;
    
end