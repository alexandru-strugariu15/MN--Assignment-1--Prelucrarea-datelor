function retval = gaussian_kernel (x, y, sigma)

  dif = x - y;
  aux = norm(dif', 2);
  retval = exp(-1 * ((aux * aux) / (2 * sigma * sigma)));

endfunction
