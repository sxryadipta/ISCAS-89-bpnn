function net = build_bpnn()

hiddenLayerSizes = [15 15];

% Use trainscg (BEST in paper)
net = feedforwardnet(hiddenLayerSizes, 'trainscg');

% Activation functions
net.layers{1}.transferFcn = 'tansig';
net.layers{2}.transferFcn = 'tansig';
net.layers{3}.transferFcn = 'purelin';

% Disable internal splitting (IMPORTANT)
net.divideFcn = 'dividetrain';

end