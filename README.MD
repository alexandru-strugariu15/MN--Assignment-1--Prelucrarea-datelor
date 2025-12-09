Strugariu Alexandru-Constantin
313CD
Tema 1 - MN

Task 1:
    -estimate_gaussian
        Functia determia media si varianta pentru datasetul dat conform formulelor date: se face suma elementelor de pe fiecare linei, iar apoi fiecare suma se imparte la numarul de vectori.

    -gaussian_distribution
        Functia calculeaza probabilitatea conform formulei date si corectate.

    -check_predictions
        Aceasta functie este utila pentru evaluarea performantei unui model de predictie prin determinarea numarului de pozitive false, negativelor false si pozitive adevarate in comparatie cu valorile reale.
    
    -optimal_threshold
        Functia determina pragul optim pentru clasificarea observatiilor ca fiind pozitive sau negative, bazandu-se pe probabilitatile asociate si valorile reale cunoscute. Utilizeaza scorul F1 pentru a gasi pragul care maximizeaza balanta intre precizie si recuperare intr-un context de clasificare binara.

Task 2:
    -linear_kernel, polynomial_kernel, gaussian_kernel
        Aceste functii implementeaza tipurile de kernel cerute conform formulelor date in enunt.
    
    -split_dataset
        Aceasta functie imparte setul de date in doua sub-seturi distincte: un set de antrenare (X_train, y_train) si un set de predictie (X_pred, y_pred). Numarul de esantioane in fiecare sub-set este determinat de procentul specificat din intregul set de date. Setul de antrenare contine primele percentage% din esantioane, iar setul de predictie contine restul de esantioane.

    -build_kernel
        Functia parcurge fiecare pereche posibila de vectori din setul de date X si aplica functia de kernel asupra acestora, rezultand valorile corespunzatoare in matricea de kernel K.

    -cholesky
        Functia parcurge fiecare element din diagonala a matricei A si calculeaza valorile corespunzatoare din matricea L utilizand formula de recursivitate a factorizarii Cholesky. Codul a fost prezentat in cadrul laboratorului de MN. 
    
    -get_lower_inverse
        Functia parcurge fiecare coloana a matricei L si rezolva sistemul de ecuatii liniare L*x = aux_i, unde aux_i este al i-ulea vector din baza standard. Aceasta abordare este eficienta deoarece matricea L este inferior triunghiulara. Rezultatele sunt stocate in matricea P, care reprezinta inversa matricei L.
    
    -get_prediction_params
        Functia incepe prin adaugarea regularizarii L2 la matricea de kernel pentru a forma K_reg. Apoi, foloseste factorizarea Cholesky pentru a calcula inversa matricei K_reg. În cele din urma, calculeaza parametrii de predictie folosind sistemul de ecuatii liniare K_reg * a = y.

    -conjugate_gradient
        Functia incepe cu o aproximare initiala a solutiei data de noi (x). Apoi, intr-o bucla while, calculeaza directia de cautare si reia acest pas cu modificarile aduse. Procesul continua pana cand norma reziduului devine mai mica decat toleranta specificata sau cand numarul maxim de iteratii este atins. La final, functia returneaza solutia aproximativa a sistemului de ecuatii liniare.

    -get_prediction_params_iterative
        Asemanator functiei get_predictions_param, functia incepe prin initializarea aproximarii initiale a solutiei x0 cu un vector de zero-uri. Apoi, calculeaza gradientul initial ca gradient = K + lambda * eye(size(K)). În cele din urma, utilizeaza functia conjugate_gradient pentru a gasi aproximarea solutiei folosind metoda gradientului conjugat.
    
    -eval_value
        Functia parcurge fiecare rand al matricei X si calculeaza valoarea de kernel intre punctul nou x si fiecare punct din setul de antrenare. Apoi, multiplica fiecare valoare de kernel cu parametrul de predictie corespunzator si le aduna pentru a obtine valoarea finala de predictie.

Task 3:
    - distinct_words
        Functia incepe prin sortarea listei de token-uri folosind functia sort. Apoi, utilizeaza functia unique pentru a identifica elementele unice din lista sortata. Astfel, se obtine un vector cu cuvintele distincte.

    -k_secv
        Aceasta functie, k_secv, imparte un sir de caractere in secvente de lungime k si le grupeaza intr-o celula. Functia incepe prin calcularea numarului de secvente posibile, n, in functie de lungimea sirului initial si lungimea secventei. Apoi, initializeaza o celula B cu dimensiunea potrivita pentru a stoca secventele rezultate. În bucla for, functia parcurge sirul de caractere initial si extrage secvente de lungime k incepand de la fiecare pozitie posibila. Fiecare secventa este apoi convertita intr-un singur sir de caractere utilizand functia strjoin, si adaugata intr-o celula corespunzatoare in vectorul rezultat B.

    -distinct_k_secv
        Functia incepe prin initializarea unei noi celule goale unique_cell_array, care va stoca secventele unice rezultate. Apoi, parcurge fiecare element din celula initiala cell_array si apeleaza functia k_secv pentru a obtine secventele de lungime k corespunzatoare fiecarui sir din celula.

    -word_idx
        Functia incepe prin initializarea unui obiect containers.Map() care va stoca maparea intre cuvinte si indici. Apoi, parcurge fiecare cuvant din vectorul de cuvinte distincte si adauga cuvantul drept cheie in mapare, cu indicele sau asociat ca valoare. La final, functia returneaza maparea rezultata intre cuvinte si indici.
    
    -k_secv_idx
        Functia incepe prin initializarea unui obiect containers.Map() folosind secventele distincte de lungime k ca chei si indicii lor asociati de la 1 la lungimea vectorului distinct_k_sec ca valori. Astfel, fiecare secventa este mapata la un indice unic. La final, functia returneaza maparea rezultata intre secvente si indici.

Rolul fiecarei cerinte se deduce din cerinta temei.