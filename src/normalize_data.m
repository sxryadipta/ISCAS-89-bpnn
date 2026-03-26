function [Xn_train, Yn_train, Xn_test, Yn_test, psX, psY] = normalize_data(X_train, Y_train, X_test, Y_test)

[Xn_train, psX] = mapminmax(X_train', -1, 1);
Xn_train = Xn_train';

Xn_test = mapminmax('apply', X_test', psX);
Xn_test = Xn_test';

[Yn_train, psY] = mapminmax(Y_train', -1, 1);
Yn_train = Yn_train';

Yn_test = mapminmax('apply', Y_test', psY);
Yn_test = Yn_test';

end