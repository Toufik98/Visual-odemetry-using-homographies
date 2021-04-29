function P = reconstruction_3D(R, T, K, p1, p2)
%Fonction qui permet de reconstuire un point 3D à l'aide séquence d'image
%   R : Vecteur contenant les possible forme de R 
%   T :  Vecteur contenant les possibles forme de T
%   K : matrice des parametres intrinsique
%   p1 : les cordonnées du point dans l'image 1
%   p2 :  les cordonnées du point dans l'image  2

    
    A1 = [p1*K*[eye(3,3) zeros(3,1)];
        p2*K*[R(1:3,1:3) T(:,1)]];
    
    [U,S,V] = svd(A1)
    
    P1 = V(:,end)
    P1 = P1/P1(4)
    t1 = R(1:3,1:3)*P1(1:3) + T(:,1)
    
    if P1(3) > 0 && t1(3) > 0
        P = P1
    end
    
        
        
    A2 = [p1*K*[eye(3,3) zeros(3,1)];
        p2*K*[R(1:3,4:6) T(:,1)]];
    
    [U,S,V] = svd(A2)
    
    P2 = V(:,end)
    P2 = P2/P2(4)
    t2 = R(1:3,4:6)*P2(1:3) + T(:,1)
    
    if P2(3) > 0 && t2(3) > 0
        P = P2
    end
    
    
    A3 = [p1*K*[eye(3,3) zeros(3,1)];
        p2*K*[R(1:3,4:6)  T(:,2)]];
    
    [U,S,V] = svd(A3)
    
    P3 = V(:,end)
    P3 = P3/P3(4)
    t3 = R(1:3,4:6)*P3(1:3)  + T(:,2)
    
    if P3(3) > 0 && t3(3) > 0
        P = P3
    end
    
    A4 = [p1*K*[eye(3,3) zeros(3,1)];
        p2*K*[R(1:3,1:3)  T(:,2)]];
    
    [U,S,V] = svd(A4)
    
    P4 = V(:,end)
    P4 = P4/P4(4)
    t4 = R(1:3,4:6)*P4(1:3)  + T(:,2)
    
    if P3(3) > 0 && t3(3) > 0
        P = P4
    end
    
    
    
    
    

end

