function unique_cell_array = distinct_k_secv(cell_array)

    unique_cell_array = {};
    for i = 1:length(cell_array)
        k_sequences = k_secv(cell_array{i}, length(cell_array{i}));
        unique_cell_array = [unique_cell_array, k_sequences];
    endfor
    unique_cell_array = unique(unique_cell_array);

endfunction
