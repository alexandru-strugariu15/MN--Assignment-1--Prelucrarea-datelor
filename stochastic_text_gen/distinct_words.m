function retval = distinct_words(tokens)

    sorted_tokens = sort(tokens);
    unique_tokens = unique(sorted_tokens);
    retval = unique_tokens;

endfunction