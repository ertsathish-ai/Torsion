%% TORSION VIRTUAL LAB - UNIT III
% Course: 231ME421 - Strength of Materials (R2023)
% Department of Mechanical Engineering
% Companion MATLAB verification script
% Units: N, mm, MPa, N.mm, GPa (converted to N/mm^2)

clc; clear; format short g;
fprintf('UNIT III - TORSION: MATLAB VERIFICATION\n\n');

%% 1. Basic torsion equation - solid circular shaft
T = 500e3;       % Torque, N.mm
L = 1000;        % Length, mm
d = 30;          % Diameter, mm
G = 80e3;        % Modulus of rigidity, N/mm^2
J = pi*d^4/32;
tau_max = T*(d/2)/J;
theta_rad = T*L/(G*J);
fprintf('1. BASIC TORSION\nJ = %.4f mm^4\ntau_max = %.4f MPa\ntheta = %.6f rad (%.5f deg)\n\n', ...
    J,tau_max,theta_rad,rad2deg(theta_rad));

%% 2. Solid / hollow circular shaft
T2 = 800e3; L2 = 1500; Do = 40; Di = 20; G2 = 80e3;
Jsolid = pi*Do^4/32;
Jhollow = pi*(Do^4-Di^4)/32;
tau_solid = T2*(Do/2)/Jsolid;
tau_hollow = T2*(Do/2)/Jhollow;
theta_solid = T2*L2/(G2*Jsolid);
theta_hollow = T2*L2/(G2*Jhollow);
fprintf('2. CIRCULAR SHAFT COMPARISON\nSolid: J=%.4f, tau=%.4f MPa, theta=%.6f rad\n', ...
    Jsolid,tau_solid,theta_solid);
fprintf('Hollow (Do=%.1f, Di=%.1f): J=%.4f, tau=%.4f MPa, theta=%.6f rad\n\n', ...
    Do,Di,Jhollow,tau_hollow,theta_hollow);

%% 3. Three-segment stepped shaft in series
T3 = 600e3; G3 = 80e3;
Ls = [500 700 300]; ds = [30 45 25];
Js = pi*ds.^4/32;
tau_segments = T3.*(ds/2)./Js;
theta_segments = T3.*Ls./(G3.*Js);
fprintf('3. STEPPED SHAFT\n');
for k=1:3
    fprintf('Segment %d: tau_max=%.4f MPa, twist=%.6f rad\n', ...
        k,tau_segments(k),theta_segments(k));
end
fprintf('Total twist = %.6f rad (%.5f deg)\n\n',sum(theta_segments),rad2deg(sum(theta_segments)));

%% 4. Shaft fixed at both ends; torque applied at junction
% Same material; torque split in proportion to torsional stiffness GJ/L.
Tap = 500e3; G4 = 80e3;
Lleft=800; dleft=40; Lright=1200; dright=30;
Jleft=pi*dleft^4/32; Jright=pi*dright^4/32;
kleft=G4*Jleft/Lleft; kright=G4*Jright/Lright;
Rleft=Tap*kleft/(kleft+kright);
Rright=Tap*kright/(kleft+kright);
theta_junction=Rleft*Lleft/(G4*Jleft);
fprintf('4. FIXED-END SHAFT\nLeft reaction=%.4f N.m; Right reaction=%.4f N.m\n', ...
    Rleft/1000,Rright/1000);
fprintf('Junction rotation=%.7f rad (%.6f deg)\n\n',theta_junction,rad2deg(theta_junction));

%% 5. Close-coiled helical spring - Wahl corrected shear stress
W=500; D=60; dwire=8;
C=D/dwire;
K_wahl=(4*C-1)/(4*C-4)+0.615/C;
tau_spring=K_wahl*8*W*D/(pi*dwire^3);
fprintf('5. HELICAL SPRING STRESS\nSpring index=%.4f; Wahl factor=%.4f; corrected stress=%.4f MPa\n\n', ...
    C,K_wahl,tau_spring);

%% 6. Close-coiled helical spring deflection
nactive=10; Gspring=80e3;
delta=8*W*D^3*nactive/(Gspring*dwire^4);
fprintf('6. HELICAL SPRING DEFLECTION\ndelta=%.4f mm\n\n',delta);

%% 7. Idealised semi-elliptic carriage (leaf) spring
% Equal leaves; central load; L is the full span.
Wleaf=4000; Lspan=1000; nleaves=8; b=50; t=8; E=200e3;
sigma_leaf=3*Wleaf*Lspan/(2*nleaves*b*t^2);
deflection_leaf=3*Wleaf*Lspan^3/(8*E*nleaves*b*t^3);
fprintf('7. CARRIAGE / SEMI-ELLIPTIC LEAF SPRING\nMaximum bending stress=%.4f MPa\nCentral deflection=%.4f mm\n', ...
    sigma_leaf,deflection_leaf);

fprintf('\nNote: These are idealised educational models. Confirm assumptions and loading conventions with the prescribed course text before assessment use.\n');
