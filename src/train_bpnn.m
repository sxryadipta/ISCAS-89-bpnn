function net = train_bpnn(net, X, Y)

% Training params
net.trainParam.epochs = 253;
net.trainParam.lr = 0.5;   % within paper range

% Momentum (only used in some algos, but keep it)
net.trainParam.mc = 0.7;

% Train
net = train(net, X', Y');

end