%On recupere les points monde
world_points = cameraParams.WorldPoints;

%on recupere la matrix des paramétres intreseque qui est la transpose de
%intrinsic matrix
K = cameraParams.IntrinsicMatrix';

%on recupere la matrice de rotation et le vecteur de translation de la premiere image
R = cameraParams.RotationMatrices(:,:,1);
T = cameraParams.TranslationVectors(1,:)';

%On calcule H qui est la matrice homographique mutlipilié par K
H = K*[R(:,1:2) T];


%On calcul u , v pour la premiére image

x1 = world_points(1,1)
y1 = world_points(1,2)
u  = (H(1,1).*x1 + H(1,2).*y1 + H(1,3))/(H(3,1).*x1 + H(3,2) + H(3,3))
v  = (H(2,1).*x1 + H(2,2).*y1 + H(2,3))/(H(3,1).*x1 + H(3,2) + H(3,3))

for i = 2:54
    x1 = world_points(i,1)
    y1 = world_points(i,2)
        
    u = [u ; (H(1,1).*x1 + H(1,2).*y1 + H(1,3))/(H(3,1).*x1 + H(3,2) + H(3,3))]

    v = [v ; (H(2,1).*x1 + H(2,2).*y1 + H(2,3))/(H(3,1).*x1 + H(3,2) + H(3,3))]
end
