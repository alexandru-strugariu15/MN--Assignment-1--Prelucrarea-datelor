function retval = k_secv_idx(distinct_k_sec)

    k_secv_map = containers.Map(distinct_k_sec, 1:numel(distinct_k_sec));
    retval = k_secv_map;
    
endfunction
