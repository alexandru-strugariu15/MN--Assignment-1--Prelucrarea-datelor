function [x] = conjugate_gradient(A, b, x0, tol, max_iter)

    x = x0;
    r = b - A * x;
    d = r;
    iter = 0;
    while norm(r) > tol && iter < max_iter
        aux = (r' * r) / (d' * A * d);
        x = x + aux * d;
        r_new = r - aux * A * d;
        beta = (r_new' * r_new) / (r' * r);
        d = r_new + beta * d;
        r = r_new;
        iter = iter + 1;
    endwhile

endfunction
