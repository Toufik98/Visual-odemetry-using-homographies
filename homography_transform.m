function y = homography_transform(x, H)
% HOMOGRAPHY_TRANSFORMATION applique une transformation homographique aux vecteurs
%   Y = HOMOGRAPHY_TRANSFORM(X, V) prend une matrice 2xN, dont chaque colonne donne 
%la position d'un point dans un plan. Il retourne une matrice 2xN dont 
%les colonnes sont les vecteurs d'entrée transformés selon l'homographie H,
%représentée par une matrice homogène 3x3.

q = H * [x; ones(1, size(x,2))];
p = q(3,:);
%on normalise par rapport à la troisiéme colonne
y = [q(1,:)./p; q(2,:)./p];
end
