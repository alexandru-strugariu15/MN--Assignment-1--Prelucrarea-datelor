function B = k_secv(A, k)

    n = length(A) - k;
    B = cell(n, 1);
    for i = 1 : n
        secv = A(i : (i+k-1));
        B{i} = strjoin(secv, ' ');
    endfor

endfunction
