function [P] = get_lower_inverse(L)

    n = size(L, 1);
    P = zeros(n);
    for j = 1 : n
        aux = zeros(n, 1);
        aux(j) = 1;
        x = zeros(n, 1);
        for i = 1:n
            sum = 0;
            for k = 1 : (i-1)
                sum = sum + L(i, k) * x(k);
            endfor
            x(i) = (aux(i) - sum) / L(i, i);
        endfor
        P(:, j) = x;
    endfor

endfunction
