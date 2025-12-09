function probabilities = multivariate_gaussian(X, mean_values, variances)

    [n, m] = size(X);
    mean_values = mean_values(:);
    probabilities = zeros(n, 1);

    baza = 1 / ((2 * pi)^(m / 2) * sqrt(det(variances)));
    inv_covariance = inv(variances);
    for i = 1:n
        diff = X(i, :) - mean_values';
        exponent = -0.5 * diff * inv_covariance * diff';
        probabilities(i) = baza * exp(exponent);
    endfor
endfunction
