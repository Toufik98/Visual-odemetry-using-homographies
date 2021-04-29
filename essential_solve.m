function E = essential_solve(p1,p2, K)
%Fonctiion qui permet d'estimer la matrice essentielle à partir de la
%matrice fondamentale
%   Detailed explanation goes here
   
    
    F = fundamental_solve(p1,p2);
    
    E = K'*F*K;
end

