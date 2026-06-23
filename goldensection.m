% GOLDENSECTION Minimizes a unimodal function f over [xl, xu]
    % Inputs:
    %   f - function handle to minimize
    %   xl - lower bound
    %   xu - upper bound
    %   epdes - precision threshold
    % Outputs:
    %   xmin - approximate x that minimizes f
    %   fmin - f(xmin)
    %   k - number of iterations


function [xmin, fmin, k, b] = goldensection(xl, xu, epdes)
t = (3-sqrt(5))/2; %tau
k = 3;             %iteration

%determine intermediates
x1 = (1 - t) * xl + t * xu; %lower inter
x2 = (1 - t) * xu + t * xl; %upper inter
f1 = (16*x1^2 - 24*x1 + 5)*exp(-x1) + 3; %lower value
f2 = (16*x2^2 - 24*x2 + 5)*exp(-x2) + 3; %upper value



ep = (1 - t)^(k - 3);       %epsilon

while ep > epdes
        if f1 > f2          %case 1
            xl = x1;
            f1 = f2;
            x1 = x2;
            x2 = (1 - t) * xu + t * xl;
            f2 = (16*x2^2 - 24*x2 + 5)*exp(-x2) + 3;
        else                %case 2
            xu = x2;
            f2 = f1;
            x2 = x1;
            x1 = (1 - t) * xl + t * xu;
            f1 = (16*x1^2 - 24*x1 + 5)*exp(-x1) + 3;
        endif
    k = k + 1;             %increment
    ep = (1 - t)^(k - 3);  %epsilon update
endwhile

xmin = (xl + xu)/2
fmin = (16*xmin^2 - 24*xmin + 5)*exp(-xmin) + 3
b = F(xmin)
endfunction
