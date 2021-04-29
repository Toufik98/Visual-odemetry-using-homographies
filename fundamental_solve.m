function F = fundamental_solve(varargin)
% fonction qui permet de calculer la matrice fondamentale à l'aide de 8
% couples de points ou plus 




    %verifie si les arguments sont structuré comme décrit en haut   
    [p1, p2] = checkargs(varargin(:));

    %Nombre de point fournis par les arguments
    Npts = length(p1);
    
    %On initialise la matrice A
    A = zeros(Npts,9)
    
    %Boucle pour completer la matrice A
    for n = 1:Npts
	u1 = p1(1,n); v1 = p1(2,n);
	u2 = p2(1,n); v2 = p2(2,n);
	A(n,:) = [u1*u2, u2*v1, u2, u1*v2, v1*v2, v2, u1, v1, 1];
    end
 
    [U,S,V] = svd(A); % Decomposition en élément singulier de A
    
    % Extrait de la matrice fondamentale
    F = reshape(V(:,9),3,3)';
    
    %forcage du rang2 
    [U,S,V] = svd(F);
    
    S(3,3) = 0
    
    F = U*S*V'
    

end


function [x1, x2] = checkargs(arg)
    
    if length(arg) == 2
	x1 = arg{1};
	x2 = arg{2};
	if ~all(size(x1)==size(x2))
	    error('x1 et x2 doivent avoir la même taille');
	elseif size(x1,1) ~= 3
	    error('x1 et x2 doivent être 3xN');
	end
	
    elseif length(arg) == 1
	if size(arg{1},1) ~= 6
	    error('L argument unique x doit être 6xN');
	else
	    x1 = arg{1}(1:3,:);
	    x2 = arg{1}(4:6,:);
	end
    else
	error('Nombre errone d arguments fournis');
    end
    
end
