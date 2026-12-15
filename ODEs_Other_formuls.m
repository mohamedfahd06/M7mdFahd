
format long

clc
clearvars
close all

X = [0.2 0.3 0.4 0.5]';
Y =[3.935 4.522 5.209 6.016]';
h = X(2)-X(1);
N = length(Y);

fun = zeros(N,1);
for i = 1:length(X)
    fun(i) = Y(i)+exp(2*X(i));
end

fun_1(:,1) = fun;

for k = 2:N
    for j = k:N
        fun_1(j,k) = fun_1(j,k-1)-fun_1(j-1,k-1);
    end 
end

y_p_1 = Y(end)+h*(fun_1(4,1)+0.5*fun_1(4,2)+5/12*fun_1(4,3)+3/8*fun_1(4,4));

X = [X; 0.6];
Y = [Y ;y_p_1];
N = length(Y);

fun = zeros(N,1);
for i = 1:length(X)
    fun(i) = Y(i)+exp(2*X(i));
end

fun_2(:,1) = fun;

for k = 2:N
    for j = k:N
        fun_2(j,k) = fun_2(j,k-1)-fun_2(j-1,k-1);
    end 
end

y_c_1 = 6.016+h*(fun_2(5,1)-0.5*fun_2(5,2)-1/12*fun_2(5,3)-1/24*fun_2(5,4)-19/720*fun_2(5,5));

the_true_value_of_y = exp(2*0.6)+2*exp(0.6);
relaive_true_error = abs((the_true_value_of_y-y_c_1)/the_true_value_of_y)*100;

fprintf('the Y after corrector = %f \nand the relaive true error = %f \n',y_c_1,relaive_true_error)