function [best_epsilon, best_F1, associated_precision, associated_recall] = optimal_threshold(truths, probabilities)
    best_epsilon = 0;
    best_F1 = 0;
    associated_precision = 0;
    associated_recall = 0;
    epsilon_values = min(probabilities) : (max(probabilities) - min(probabilities)) / 1000 : max(probabilities);

    for epsilon = epsilon_values
        predictions = probabilities < epsilon;
        tp = sum(predictions(truths == 1));
        fp = sum(predictions(truths == 0));
        fn = sum(truths(truths == 1) & predictions(truths == 1) == 0);
        precision = tp / (tp + fp);
        recall = tp / (tp + fn);
        F1 = 2 * (precision * recall) / (precision + recall);
        if F1 > best_F1
            best_epsilon = epsilon;
            best_F1 = F1;
            associated_precision = precision;
            associated_recall = recall;
        endif
    endfor
endfunction
