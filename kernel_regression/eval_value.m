function pred = eval_value(x, X, f, f_param, a)

    [n,~] = size(X);
    pred = 0;
    for i = 1:n
        kernel_value = f(x, X(i, :), f_param);
        pred = pred + a(i) * kernel_value;
    endfor

endfunction
