function [X_train, Y_train, X_test, Y_test] = load_data()

train = readmatrix('../data/train_data.csv');
test  = readmatrix('../data/test_data.csv');

X_train = train(:,1:9);
Y_train = train(:,10);

X_test = test(:,1:9);
Y_test = test(:,10);

end