format long

clc
clearvars
close all

Matrix_of_coeffs = [4 -2 1;
    3 6 -2;
    3 3 -11];

Martix_of_RHS_vector = [0.6;
    4;
    -33];

number_of_iteration = 2;

Vector_initial = [-0.3;
    0.3;
    3.3];

N = length(Martix_of_RHS_vector);
X = zeros(N,1);

for j = 1:number_of_iteration

    po = Vector_initial;

    for i = 1:N


        X(i) = Martix_of_RHS_vector(i)/Matrix_of_coeffs(i,i) ... 
            -Matrix_of_coeffs(i,[1:i-1,i+1:N])*Vector_initial([1:i-1,i+1:N])/Matrix_of_coeffs(i,i);
        Vector_initial(i) = X(i);
    end 
    Ea = abs((X-po)./X)*100;
end
fprintf('x1 = %f \n',X(1))
fprintf('the approxmate relative error of X1 = %f \n',Ea(1))
fprintf('x2 = %f \n',X(2))
fprintf('the approxmate relative error of X2 = %f \n',Ea(2))
fprintf('x2 = %f \n',X(3))
fprintf('the approxmate relative error of X3 = %f \n',Ea(3))
