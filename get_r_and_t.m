function [R, T] = get_r_and_t(E)
%Fonctui qui permet de récuper les Matrices de rotation et de tranlsation
%depuis la matrice essentielle 

  % SVD 
    [U, S, V] = svd(E)
    
    W = [0, -1, 0 ; 1,0, 0; 0, 0, 1];
    %les deux cas possible de R
    R1 = U*W*V';
    R2 = U*W'*V';
    R = [R1 R2];
    %les deux cas possible de T
    T1 = -R1*U(:,3);
    T2 = -R2*U(:,3)

    T = [T1 T2]
end

