% HOMOGRAPHY2D - calcule l'homographie 2d
%
% Usage:   H = homography2d(x1, x2)
%          H = homography2d(x)
%
% Arguments:
%          x1  - 3xN ensemble de points homogènes
%          x2  - 3xN ensemble de points homogènes tels que x1<->x2
%         
%           x  - Si un seul argument est fourni, on suppose qu'il se présente sous 
%            la forme x = [x1 ; x2].
% Retours:
%          H - l'homographie 3x3 telle que x2 = H*x1



function H = homography2d(varargin)
    
    %verifie si les arguments sont structuré comme décrit en haut   
    [p1, p2] = checkargs(varargin(:));

    %Nombre de point fournis par les arguments
    Npts = length(p1);
    
    %On initialise la matrice A
    A = zeros(2*Npts,9);
    
    %Le vecteur ligne contenant 
    O = [0 0 0];
    
    %Boucle pour completer la matrice A
    for n = 1:Npts
	p = p1(:,n)';
	u = p2(1,n); v = p2(2,n); 
	A(2*n-1,:) = [O -p v*p];
	A(2*n,:) = [p O -u*p];
    end
 
    [U,S,V] = svd(A); % Decomposition en élément singulier de A
    
    % Extrait d'homographie
    H = reshape(V(:,9),3,3)';
    

%--------------------------------------------------------------------------
% Fonction permettant de vérifier les valeurs des arguments et de définir les valeurs par défaut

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
    