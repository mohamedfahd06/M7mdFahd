format long

clc
clearvars
close all

MAT_A = [8 0 0 0;
        0 5 2 0;
        0 2 2 0;
        0 0 0 10];    % Given Value 

B = [8];

C = [5 2;
    2 2];

D = [10];

X_0_1 = [0.9;
        0.55];        % Initial Value for find Lmda_Max

X_0_2 = [-0.45;       % Initial Value for find Lmda_Min
        0.96];
X_given = [X_0_1 X_0_2];

% for B = [8]

Eign_value_B = 8;
cross_X_B = [1];

% for the Matrix A 

Eign_value_A_1 = 8;
cross_Eignvector_A_1 = [1;
             0;
             0;
             0];

% for  C

for i = 1:5
    
    iterat = C*X_given(:,1);
    Lamda_Max_c_1 = max(iterat);
    iterat = 1/Lamda_Max_c_1*iterat;
    iterat = C*iterat;
    Lamda_Max_c_2 = max(iterat);
    iterat = 1/Lamda_Max_c_2*iterat;

end

the_Eigenvalue_for_c = round(Lamda_Max_c_2);
the_Cross_eign_vector_for_c =  round(iterat);

% for Matrix A

Eign_value_A_2 =the_Eigenvalue_for_c; 
cross_Eignvector_A_2 = [0;
             the_Cross_eign_vector_for_c
             0];

C_inv = inv(C);
for i = 1:5
    
    iterat_1 = C_inv*X_given(:,2);
    Lamda_Min_c_1 = max(iterat_1);
    iterat_1 = 1/Lamda_Min_c_1*iterat_1;
    iterat_1 = C_inv*iterat_1;
    Lamda_Min_c_2 = max(iterat_1);
    iterat_1 = 1/Lamda_Min_c_2*iterat_1;

end

the_Eigenvalue_for_c_1 = round(Lamda_Min_c_2);
the_Cross_eign_vector_for_c_1 =  round(iterat_1);

% for Matrix A

Eign_value_A_3 =the_Eigenvalue_for_c_1; 
cross_Eignvector_A_3 = [0;
             the_Cross_eign_vector_for_c_1
             0];

% for D = [10]

Eign_value_D = 10;
cross_X_D = [1];

% for the Matrix A 

Eign_value_A_4 = 10;
cross_Eignvector_A_4 = [0;
             0;
             0;
             1];

fprintf('the Eignvalues For Matrix A LMDA_1 = %d, LMDA_2 = %d, LMDA_3 = %d, LMDA_4 = %d \n',Eign_value_A_1,Eign_value_A_2,Eign_value_A_3,Eign_value_A_3)
fprintf('the Max Eignvalue = %d , the Min Eignvalue = %d \n',10,1)
cross_Eignvector_A_1
cross_Eignvector_A_2
cross_Eignvector_A_3
cross_Eignvector_A_4
Deflated_Mat = MAT_A - 10/(norm(cross_Eignvector_A_4))^2*cross_Eignvector_A_4*cross_Eignvector_A_4'