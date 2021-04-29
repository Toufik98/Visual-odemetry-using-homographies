
%Recuperation de la matrice intrinseque
K = cameraParams.IntrinsicMatrix';

%les 54 points de la mire dans le repere monde
world_points = cameraParams.WorldPoints';
%les points homogenisé 
world_points = [ world_points ; ones(1,54)];

%les 54 points projetté dans l'image 1
image_points = cameraParams.ReprojectedPoints(:,:,1)';
%les 54 points homogenisé 
image_points = [image_points ; ones(1,54)];

%calcul de la matrice homographie
H = homography2d(world_points, image_points);

%verification de la validité de la matrice homogene
p = homography_transform(cameraParams.WorldPoints', H)











