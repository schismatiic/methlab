%Matriz de coeficientes
A = [2 -1 1; 
    3 3 9; 
    3 3 5];
%Términos independientes
b = [2;
    -1;
    4];

%Hola Andrés
%La de abajo es una matriz aumentada. Simplemente junté la matriz de
%coeficentes y el vector de términos independientes
Ab = [A, b];

%size() es para obtener las dimensiones de la matriz
[n, m] = size(A);

%Lo siguiente es para llenar de ceros todo lo que está debajo de la
%diagonal principal
for i=1:n-1
    for j=i+1:n
        A(j,:)=A(j,:)-(A(j,i)/A(i,i))*A(i,:); %Quiten el ";" para ver :D
    end
end
