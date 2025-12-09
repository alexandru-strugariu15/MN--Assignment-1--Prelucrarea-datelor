function probability = gaussian_distribution(X, mean_value, variance)

    exponent = -0.5 * ((X - mean_value).^2) / variance;
    probability = (1 / sqrt(2 * pi * variance)) * exp(exponent);

endfunction
