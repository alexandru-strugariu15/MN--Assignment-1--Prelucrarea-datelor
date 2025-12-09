function [a] = get_prediction_params_iterative(K, y, lambda)

    x0 = zeros(size(K, 1), 1);
    gradient =  K_reg = K + lambda * eye(size(K));
    a = conjugate_gradient(gradient, y, x0, 1e-5, 1001); 

endfunction
