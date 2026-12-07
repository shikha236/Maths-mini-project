clc;
clear;
close all;

% Student Performance Analysis

% Step 1: Create student marks matrix

marks = [75 80 78;
    65 70 68;
    85 88 90;
    55 60 58;
    90 92 89;
    70 72 75;
    60 65 62;
    80 85 82;
    50 55 52;
    95 90 94];

% Step 2: Create attendance data

attendance = [90;75;95;65;98;80;70;88;60;99];

% Step 3: Display the data

disp('STUDENT MARKS DATA');
disp(marks);

disp('STUDENT ATTENDANCE DATA');
disp(attendance);




% Step 4: Statistical Analysis

disp('STATISTICAL ANALYSIS');

% Calculate Mean
meanMarks = mean(marks);
disp('Mean of each subject:');
disp(round(meanMarks));

% Calculate Median
medianMarks = median(marks);
disp('Median of each subject:');
disp(round(medianMarks));

% Calculate Mode
modeMarks = mode(marks);
disp('Mode of each subject:');
disp(modeMarks);

% Calculate Range
rangeMarks = max(marks) - min(marks);
disp('Range of each subject:');
disp(rangeMarks);

% Calculate Variance
varianceMarks = var(marks);
disp('Variance of each subject:');
disp(round(varianceMarks));

% Calculate Standard Deviation
stdMarks = std(marks);
disp('Standard Deviation of each subject:');
disp(round(stdMarks));





% Step 5: Correlation Analysis

% Calculate average marks of each student
avgMarks = mean(marks,2);

disp('Average Marks of Each Student:');
disp(avgMarks);

% Calculate correlation
R = corrcoef(attendance,avgMarks);

correlation = R(1,2);

disp('Correlation between Attendance and Marks:');
disp(correlation);

% Interpret correlation
if correlation > 0
    disp('Positive Correlation');
elseif correlation < 0
    disp('Negative Correlation');
else
    disp('No Correlation');
end





% Step 6: Linear Regression

% Fit linear regression model
p = polyfit(attendance,avgMarks,1);

% Predict marks
predictedMarks = polyval(p,attendance);

% Display predicted marks
disp('Predicted Marks of Students:');
disp(predictedMarks);

% Predict marks for 85% attendance
futureAttendance = 85;

futureMarks = polyval(p,futureAttendance);

fprintf('Predicted marks for 85%% attendance: %.2f\n',futureMarks);

% Display regression equation
fprintf('Regression Equation: y = %.2fx + %.2f\n',p(1),p(2));





% Step 7: Hypothesis Testing using T-test

% Divide students into two groups
group1 = avgMarks(1:5);
group2 = avgMarks(6:10);

% Perform independent t-test
[h,pValue,ci,stats] = ttest2(group1,group2);

% Display results
disp('HYPOTHESIS TESTING RESULTS');

disp('Group 1 Average Marks:');
disp(mean(group1));

disp('Group 2 Average Marks:');
disp(mean(group2));

disp('P-value:');
disp(pValue);

disp('T-statistic:');
disp(stats.tstat);

% Interpret results
if h == 1
    disp('Significant difference between two groups.');
else
    disp('No significant difference between two groups.');
end





% Step 8: Graph Generation

% Graph 1: Attendance vs Marks

figure;
scatter(attendance,avgMarks,'filled');
hold on;

plot(attendance,predictedMarks,'r','LineWidth',2);

xlabel('Attendance (%)');
ylabel('Average Marks');

title('Attendance vs Student Marks');

legend('Actual Marks','Regression Line');

grid on;
hold off;






% Graph 2: Subject-wise Performance

figure;

bar(mean(marks));

set(gca,'XTickLabel',{'Maths','Python','DBMS'});

xlabel('Subjects');
ylabel('Average Marks');

title('Subject-wise Student Performance');

grid on;






% Graph 3: Group Performance Comparison

figure;

boxplot([group1;group2], ...
    [ones(5,1);2*ones(5,1)]);

xlabel('Student Groups');
ylabel('Average Marks');

title('Performance Comparison of Two Groups');

grid on;





% Step 9: Student Performance Report

disp('STUDENT PERFORMANCE REPORT');

for i = 1:10
    fprintf('Student %d: Average Marks = %.2f\n', ...
        i,avgMarks(i));
end

fprintf('Overall Average Marks = %.2f\n',mean(avgMarks));

fprintf('Average Attendance = %.2f%%\n',mean(attendance));

disp('Project Analysis Completed Successfully.');


