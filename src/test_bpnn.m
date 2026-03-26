function Y_pred = test_bpnn(net, X_test, psY)

Y_pred_norm = net(X_test');

% Reverse normalization
Y_pred = mapminmax('reverse', Y_pred_norm, psY);

Y_pred = Y_pred';

end