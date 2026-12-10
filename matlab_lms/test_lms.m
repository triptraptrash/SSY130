% A simple example of the LMS algorithm written in Matlab
% The C function 'my_lms' should be close to what's done in the file 'my_lms.m'

% In this file, call the LMS algorithm with a bunch of "recorded" data and draw some plots

clear variables
close all
format short eng
clc

%Simulation set-up
fs = 16e3;		%System sample-rate
T = 15;			%Total simulation time

%Test with broad-band noise
lms_state = rand([1,T*fs]);	%Disturbance data

%100 elements ------------------------------------------

h_first_100 = flipud([.000469958;
        -5.20447e-5;
        -.000572769;
        -.0010841;
        -.00155546;
        -.00198523;
        -.00235608;
        -.00266872;
        -.00288188;
        -.00300925;
        -.00304538;
        -.00298865;
        -.00284465;
        -.00261999;
        -.00231581;
        -.00193772;
        -.00150541;
        -.00101969;
        -.000504696;
        2.69049e-5;
        .000560218;
        .00107361;
        .00156167;
        .00199865;
        .00238385;
        .00269514;
        .00293054;
        .00307914;
        .00312724;
        .00308763;
        .00295112;
        .00273219;
        .00244164;
        .0020779;
        .00164906;
        .00116764;
        .000635316;
        8.01514e-5;
        -.000477024;
        -.00102224;
        -.00153328;
        -.00200478;
        -.00241872;
        -.00276091;
        -.00301507;
        -.00317492;
        -.00324107;
        -.0032071;
        -.0030735;
        -.00284829;
        -.00253612;
        -.00214645;
        -.00171045;
        -.0012203;
        -.000690474;
        -.000144229;
        .000410207;
        .000953093;
        .00146858;
        .00194398;
        .00236901;
        .00272098;
        .00299426;
        .0031784;
        .00327424;
        .00327573;
        .00318029;
        .00298931;
        .00271601;
        .00235928;
        .00192981;
        .00144047;
        .000889845;
        .000309138;
        -.000279859;
        -.000864407;
        -.00141118;
        -.00191788;
        -.00236834;
        -.00274753;
        -.00305251;
        -.00326474;
        -.00338132;
        -.00339775;
        -.00331442;
        -.00313299;
        -.00285844;
        -.00249639;
        -.00206058;
        -.00156398;
        -.00101876;
        -.000441308;
        .000154363;
        .000749729;
        .00132373;
        .00186117;
        .00234982;
        .00277091;
        .00310882;
        .00335618]).';



%changing from 100 to 10 elements NO RESET --------------------------------

h_then_10_no = flipud([-.00018828;
        -8.79686e-5;
        6.27016e-6;
        -3.18178e-5;
        -.000177265;
        -.000494743;
        -.000292752;
        -3.1318e-5;
        .000202904;
        4.61766e-5]).';


%changing from 100 to 10 elements WITH RESET AFTER CHANGING TO 10 --------------------------------

h_first_10_reset = flipud([-.0462201;
        -.0347776;
        -.0223008;
        -.00915892;
        .00425547;
        .0175433;
        .0303087;
        .0421708;
        .052778;
        .0618125]).';

%changing from 10 to 100 NO RESET -------------------------------

h_then_100_no = flipud([-.000772248;
        -.00182201;
        -.0015511;
        1.39936e-5;
        .000119497;
        -.00144382;
        -.00302494;
        -.00437249;
        -.00437996;
        -.00285367;
        -.00189321;
        -.001383;
        -.00133645;
        -.00223339;
        -.00295577;
        -.00119009;
        -.00122872;
        -.000771807;
        -.000537625;
        -.00234884;
        -.00172458;
        -.00112901;
        -.00136874;
        .00106089;
        .00284036;
        .00475109;
        .00668492;
        .00485101;
        .00214965;
        .00179948;
        .00445626;
        .00860995;
        .0105998;
        .00938285;
        .00591113;
        .00519807;
        .00493378;
        .00416976;
        .00243205;
        -.00294257;
        -.00124456;
        .00326277;
        .00404818;
        .00139534;
        -.00854782;
        -.021499;
        -.0247591;
        -.0196667;
        -.0079569;
        -.00451305;
        -.0118818;
        -.0175206;
        -.0165665;
        .00147592;
        .0262462;
        .0304517;
        .0172524;
        .00495534;
        -.00492996;
        -.00431548;
        .002332;
        .00210254;
        -.00035793;
        -.0011655;
        -.000183372;
        .000372009;
        -2.93735e-6;
        -.000186032;
        -5.98041e-5;
        4.03864e-5;
        -4.2532e-5;
        -7.03079e-5;
        -7.38808e-5;
        3.94466e-5;
        -.000186498;
        -.000102186;
        -.000158118;
        -5.11163e-5;
        9.57549e-6;
        8.49011e-5;
        2.03352e-5;
        -4.8971e-5;
        8.82026e-5;
        9.11682e-5;
        -2.78069e-5;
        7.92675e-5;
        5.15198e-5;
        -1.93809e-5;
        -.000300316;
        7.6816e-5;
        .000127498;
        -.000199714;
        -.000275527;
        -9.76601e-5;
        .000176303;
        8.64538e-5;
        -.000222322;
        5.0967e-6;
        7.29973e-5;
        -.000227816]).';


%changing from 10 to 100 WITH RESET -------------------------------

h_then_100_reset = flipud([-.000724497;
        -.00181793;
        -.00109622;
        .000126962;
        .000220124;
        -.000884455;
        -.00257491;
        -.00405954;
        -.00433219;
        -.00299413;
        -.00180283;
        -.00131328;
        -.00130117;
        -.00230188;
        -.00240231;
        -.0010095;
        -.000839873;
        -.000822168;
        -.000919061;
        -.00235065;
        -.00167491;
        -.00109864;
        -.00107755;
        .00122266;
        .0028412;
        .00434179;
        .00573824;
        .00447698;
        .00282981;
        .00310856;
        .00531038;
        .00828766;
        .00973687;
        .00883282;
        .00634648;
        .00580805;
        .00515674;
        .00390801;
        .0017632;
        -.00154325;
        .000161862;
        .00343344;
        .00345078;
        3.48537e-6;
        -.00909578;
        -.0195628;
        -.0224269;
        -.0181889;
        -.00992527;
        -.00739241;
        -.0123093;
        -.0153469;
        -.0122278;
        .00262835;
        .0217201;
        .0263318;
        .0172635;
        .00650756;
        -.00287076;
        -.00414074;
        -3.25338e-5;
        .000925237;
        .000161608;
        -.00034441;
        -.00028153;
        -5.6573e-5;
        5.01761e-6;
        7.65219e-5;
        .00016369;
        -2.81038e-5;
        -.000130775;
        -8.67759e-5;
        9.69886e-5;
        .000157428;
        .00013186;
        8.94002e-5;
        -3.74075e-6;
        .000102889;
        .000322117;
        .000277338;
        7.95847e-5;
        8.54729e-5;
        8.60397e-6;
        8.63806e-5;
        .000123469;
        .000104781;
        5.82595e-5;
        7.37799e-5;
        .000162546;
        4.98372e-5;
        -1.88279e-5;
        -7.35308e-5;
        2.6938e-5;
        -2.38497e-5;
        -2.7997e-5;
        -.000130397;
        -.000293583;
        -.000113545;
        1.27234e-5;
        .000150274]).';

h= [h_then_100_reset h_first_10_reset];
%Generate x simply as the convolution of h and the disturbance
x = conv(lms_state,h.');
x = x(length(h):end-length(h)+1);

%Set up LMS algorithm parameters
mu = 1e-3;
lms_coeffs = zeros(size(h));	%Initialize the h_hat to all zeros (arbitrary choice)
block_size = length(lms_state) - length(lms_coeffs) + 1;	%For convenience, set the "block size" to be all the data we need to process

%Perform all LMS filtering
[xhat, e, ~, lms_coeffs_hist] = my_lms(lms_state, lms_coeffs, x, block_size, mu);

%LMS coefficients end up being stored in reverse order, flip to generate
%h_hat
h_hat_hist = flipud(lms_coeffs_hist.');

fprintf(['   Actual channel impulse response h = ' num2str(h,'%10f') '\n']);
fprintf(['Estimated channel impulse response h = ' num2str(h_hat_hist(:,end).', '%10f') '\n']);

%Generate some plots

%Create x-axis vector
n = 1:block_size;
t = n*1/fs;

figure(1);
plot(t,e);
title('Filter error $e[n]$', 'Interpreter', 'latex');
xlabel('Time [s]');
ylabel('Error [-]');

% figure(2);
% yyaxis left
% fig_h = plot(t, h_hat_hist);
% ax = axis();
% axis(ax .* [1 1 1.2 1.2]); %Increase y extent
% title('Estimated filter/actual channel coefficient history');
% xlabel('Time [s]');
% ylabel('Estimated h[n]');
% h_n = num2str(cumsum(ones(length(fig_h),1)));
% 
% 
% yyaxis right
% plot(t, repmat(h(:), 1, length(t)));
% axis(ax .* [1 1 1.2 1.2]); %Increase y extent
% 
% labels_hat = arrayfun(@(x) ['$\hat{h}[', x, ']$'], h_n, 'un', false);
% labels_act = arrayfun(@(x) ['$h[', x, ']$'], h_n, 'un', false);
% legend([labels_hat; labels_act], 'Interpreter', 'latex');
% ylabel('Actual h[n]');


h= h_first_100;
figure(3)
stem(h.')
title('Filter coefficient weights first 100 no reset');
xlabel('Index');
ylabel('h(n)');


h= h_then_10_no;
figure(4)
stem(h.')
title('Filter coefficient weights then 10 no reset');
xlabel('Index');
ylabel('h(n)');

h= h_first_10_reset;
figure(5)
stem(h.')
title('Filter coefficient weights first 10 with reset');
xlabel('Index');
ylabel('h(n)');


h= h_then_100_no;
figure(6)
stem(h.')
title('Filter coefficient then 100 no reset');
xlabel('Index');
ylabel('h(n)');
