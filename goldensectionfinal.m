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


function [xmin, fmin, xhist, fhist, itable] = goldensectionfinal(xl, xu, epdes)
format long
t = (3-sqrt(5))/2; %tau
k = 4;             %iteration
row = 5;

output_precision(7);

%determine intermediates
x1 = (1 - t) * xl + t * xu; %lower inter
x2 = (1 - t) * xu + t * xl; %upper inter
fl = F(xl);
fu = F(xu);
f1 = F(x1); %lower value
f2 = F(x2); %upper value

%plot the function
x = 0:0.00001:1; %domain
plot (x, ((16*(x.^2) - 24*x + 5).* exp(-x)+3), '-k'); %plot
hold on
xlabel('design variable, x')
ylabel('objective fcn, f(x)')
grid on

%plot the circles
axis([0 1 0 8]); %redefine axis
plot([xl, xu], [fl, fu], 'or'); %plot bounds
plot([x1, x2], [f1, f2], 'or'); %plot first intermediates
xhist = [xl, xu, x1, x2];
fhist = [F(x1), F(xu), F(x1), F(x2)];
itable = [];
ep = (1 - t)^(k - 3);       %epsilon

while ep > epdes
  itable(row, :) = [k, xl, x1, x2, xu];
        if f1 > f2          %case 1
            xl = x1;
            fl = f1;
            f1 = f2;
            x1 = x2;
            x2 = (1 - t) * xu + t * xl;
            f2 = F(x2);
            xnew = x2;
            plot(xnew, F(xnew), 'or'); %plot new point
        else                %case 2
            xu = x2;
            fu = f2;
            f2 = f1;
            x2 = x1;
            x1 = (1 - t) * xl + t * xu;
            f1 = F(x1);
            xnew = x1;
            plot(xnew, F(xnew), 'or'); %plot new point
        endif
    k = k + 1;             %increment
    xhist(k)= xnew;
    fhist(k) = F(xnew);
    ep = (1 - t)^(k - 3);  %epsilon update
    row = row + 1;
endwhile

xmin = (xl + xu)/2
fmin = F(xmin)

endfunction
