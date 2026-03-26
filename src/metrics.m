function metrics(Y_true, Y_pred)

mse_val = mean((Y_true - Y_pred).^2);
rmse_val = sqrt(mse_val);
R = corr(Y_true, Y_pred);

fprintf('MSE: %f\n', mse_val);
fprintf('RMSE: %f\n', rmse_val);
fprintf('R: %f\n', R);

end