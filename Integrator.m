n = length(Id);
S = 0;
for i=136909:242360
    S = S + (Is(i)+Is(i+1))*(tout(i+1)-tout(i))/2;
end
av = 1/0.2*S;