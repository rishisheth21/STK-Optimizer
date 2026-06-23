%input the xl and xu
%user inputs  lower and upper bounds
%determines first intermediates
%use golden section compare the intermediates to add another point/shift others

%note completed code was pasted into google docs, code below attempts at making f values negative
%this is bc we are optimizing a maximum, so to use a golden section make it negative

function [xmin, fmin, xhist, fhist, itable] = STKgoldensection(xl, xu)

%constants
t = (3-sqrt(5))/2; %tau
k = 4;             %iteration
cont = true;      %cont variable will prompt the user if they wish to continue with the golden section
row = 5;
output_precision(7);

%call for STK output of lower and upper bound inputs
fl = (input(['The STK output for xl = ',num2str(xl),' is...'])); %lower
fle = (-(fl));
fu = (input(['The STK output for xu = ',num2str(xu),' is...'])); %upper
fue = (-(fu));

%determine intermediates
x1 = (1 - t) * xl + t * xu; %lower inter
x2 = (1 - t) * xu + t * xl; %upper inter

%call for STK output of lower and upper intermediate inputs
f1 = input(['The STK output for x1 (lower intermediate) = ',num2str(x1),' is...']); %lower
f1e = (-(f1));
f2 = input(['The STK output for x2 (upper intermediate) = ',num2str(x2),' is...']); %upper
f2e = (-(f2));

%table functions
output_precision(7);
xhist = [xl, xu, x1, x2];
output_precision(7);
fhist = [fl, fu, f1, f2];
itable = [];
ep = (1 - t)^(k - 3);       %epsilon

printf('Press ESC to stop...\n');
key = 0;
while key != 27
  itable(row, :) = [k, xl, x1, x2, xu];
        if f1e > f2e         %case 1
            xl = x1;
            fle = f1e;
            f1e = f2e;
            x1 = x2;
            x2 = (1 - t) * xu + t * xl;
            xnew = x2;
            %disp(['xnew = ', num2str(xnew)]); %print the new value to test in STK
            f2 = input(['The STK output for x2 (new upper intermediate) = ',num2str(x2),' is...']); %update f2
            f2e = (-(f2));
            fnew = f2;
        else                %case 2
            xu = x2;
            fue = f2e;
            f2e = f1e;
            x2 = x1;
            x1 = (1 - t) * xl + t * xu;
            xnew = x1;
            %disp(['xnew = ', num2str(xnew)]); %print the new value to test in STK
            f1 = input(['The STK output for x1 (new lower intermediate) = ',num2str(x1),' is...']); %update f1
            f1e = (-(f1));
            fnew = f1;
        endif
    k = k + 1;             %increment
    row = row + 1;         %add row to the itable
    xhist(k)= xnew;        %add to xhist
    fhist(k) = fnew;       %add to yhist

    %cont update - prompts the user to continue or not
    plot(xhist, fhist, 'ok');
    key = kbhit();
    if key == -1
      key = 0;
    endif
endwhile

xmin = (xl + xu)/2
disp('   xhist     fhist');
output_precision(7);
disp([xhist' fhist']);

endfunction

