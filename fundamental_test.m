
%calcul de la matrice fondamental 
%p1 et p2 sont récupére à l'aide de ginput()
F = fundamental_solve(p1', p2');

display(p1(1,:)*F*p2(1,:)');