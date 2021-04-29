%matrice intrinséque
K = cameraParams.IntrinsicMatrix';

%calcul de ma trice essentielle
E = essential_solve(p1', p2',K);
%recuperation des R et T
[R, T] = get_r_and_t(E);
%construction de P
P = reconstruction_3D(R,T,K, p1(1,:),p2(1,:))

