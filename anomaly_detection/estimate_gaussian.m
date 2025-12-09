function [mean_values variances] = estimate_gaussian(X)
    [m, n] = size(X);
    mean_values = zeros(1, n);
    variances = zeros(n,n);
    for j = 1:n
        suma = 0;
        for i = 1:m
            suma = suma + X(i, j);
        endfor
        mean_values(1, j) = suma/ m;
    endfor
    for j =1:m
        diff = (X(j, :) - mean_values)'*(X(j, :)- mean_values);
        variances = variances + diff/m;
    endfor
endfunction