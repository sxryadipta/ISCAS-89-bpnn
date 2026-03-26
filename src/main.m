clc; clear; close all;

% Load data
[X_train, Y_train, X_test, Y_test] = load_data();

% Normalize [-1,1]
[Xn_train, Yn_train, Xn_test, Yn_test, psX, psY] = normalize_data(X_train, Y_train, X_test, Y_test);

% Build network
net = build_bpnn();

% Train
net = train_bpnn(net, Xn_train, Yn_train);

% Test
[Y_pred] = test_bpnn(net, Xn_test, psY);

% Metrics
metrics(Y_test, Y_pred);
