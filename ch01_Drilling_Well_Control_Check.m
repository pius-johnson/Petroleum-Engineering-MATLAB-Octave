%% A script to evaluate the well control status of a vertical exploration well
clc;clear;

% Given;
TVD_ft = 11500;
MW_ppg = 11.8;
Pp_psi = 6850;
FG_ppg = 14.2;
dP_ann_psi = 280;

% where;
% TVD = total vertical depth of well in feet(ft)
% MW = current mud weight in pounds per gallon(ppg)
% Pp = formation pore pressure in psi (psi)
% FG = formation fracture gradient in pounds per gallon (ppg)

% 1. Calculating hydrostatic pressure(Ph) of the mud column in psi at TD;

Ph_psi = 0.052 * MW_ppg * TVD_ft;

% 2. Checking for overbalance and underbalance status of well(delta_P);

delta_P = Ph_psi - Pp_psi;

if delta_P > 0

  fprintf('Status: well is OVERBALANCED(safe)\n');
else
  fprintf('Status: well is UNDERBALANCED(kick warning!)\n');
end

% 3. Calculating P_frac: maximum allowable wellbore pressure before fracture(psi)

P_frac_psi = 0.052 * FG_ppg * TVD_ft;

if Ph_psi < P_frac_psi
  fprintf('Status: wellbore pressure is safely below fracture limit\n')
else
  fprintf('Status: Lost Circulation/Formation Fracture!\n')
end


% 4. Calculating kick_margin: safety cushion between P_frac_psi and Ph_psi;

kick_margin_psi = P_frac_psi - Ph_psi;

% Calculating kick margin in ppg;

kick_margin_ppg = kick_margin_psi/( 0.052 * TVD_ft);

% 5. Calculating ECD(Equivalent Circulating Density) when pumps are ON!
% When pumps are on and well is circulating;

P_tbh_circ_psi = Ph_psi + dP_ann_psi;

% where P_tbh_circ_psi = Total Circulating Bottom-Hole Pressure (psi)
% dP_ann_psi = Annular Frictional Pressure Loss while Circulating(psi)

ECD_ppg = P_tbh_circ_psi/(0.052 * TVD_ft);

if ECD_ppg < FG_ppg
  fprintf('Status: circulating ECD is safely below fracture limit\n');
else
  fprintf('Status: WARNING! Circulating ECD exceeds fracture gradient(Lost Circulation Risk!)\n');
  end


fprintf('=== DRILLING WELL CONTROL & ECD DIAGNOSTIC REPORT ===\n');
fprintf('Static Hydrostatic Pressure (Ph):   %.2f psi\n', Ph_psi);
fprintf('Overbalance Margin (delta_P):       %.2f psi\n', delta_P);
fprintf('Formation Fracture Pressure:        %.2f psi\n', P_frac_psi);
fprintf('Static Kick Margin:                 %.2f psi (%.2f ppg)\n', kick_margin_psi, kick_margin_ppg);
fprintf('Circulating Bottom-Hole Pressure:   %.2f psi\n', P_tbh_circ_psi);
fprintf('Equivalent Circulating Density:     %.2f ppg (Limit: %.2f ppg)\n', ECD_ppg, FG_ppg);






