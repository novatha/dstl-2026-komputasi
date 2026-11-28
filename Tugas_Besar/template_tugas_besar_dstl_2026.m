%% =========================================================================
%% TEMPLATE STARTER TUGAS BESAR 2 MINGGU DSTL 2026 (MATERI MINGGU 1-10)
%% Jurusan Teknik Elektro - Fakultas Teknik - Universitas Bengkulu
%% Dosen Pengampu: Ir. Novalio Daratha, S.T., M.Sc., Ph.D.
%% =========================================================================
clear; clc;

nama_mhs = 'NAMA MAHASISWA / KELOMPOK';
npm_mhs  = 'G1D024000';
k        = 0;   % GANTI dengan 2 digit terakhir NPM (00 s.d. 99)

fprintf('=== TUGAS BESAR 2 MINGGU DSTL 2026 (MG 1-10) | %s (k=%02d) ===\n', nama_mhs, k);

%% TAHAP 1 (MINGGU 1-3): DAYA 3-FASA, PER-UNIT & TRAFO DAYA 60 MVA
S_base = 100e6; V_b_tr = 150e3; V_b_dis = 20e3;
P_ind  = (12 + 0.05*k) * 1e6;  % W (pf awal 0.78 -> target 0.95)
% TODO 1.1: Hitung Qc (MVAR) dan persentase penurunan arus saluran
% TODO 1.2: Konversikan Xg1, Xt1, Xt3 ke basis 100 MVA
% TODO 1.3: Ekstraksi R_eq, X_eq Trafo T3 (60 MVA) & hitung %VR, efisiensi pada m=(80+0.1*k)%

%% TAHAP 2 (MINGGU 4-7): SALURAN TRANSMISI, PEMBANGKITAN & DISTRIBUSI 20 kV
% TODO 2.1 (Mg 4): Susun Matriks ABCD Nominal-Pi SUTT 110 km (z=0.132+j0.400, y=j2.84e-6)
% TODO 2.2 (Mg 5): Hitung Zc, SIL, tegangan Ferranti saluran 275 kV (320+0.5*k) km & MVAR reaktor shunt
% TODO 2.3 (Mg 6): Hitung Energi Harian, Load Factor, & CF PLTU dari P_blok = [145 195 235 270] + 0.2*k
% TODO 2.4 (Mg 7): Hitung drop tegangan 3 segmen penyulang 20 kV (tanpa & dengan PLTS 1.5 MW) + SAIFI/SAIDI

%% TAHAP 3 (MINGGU 8): ALIRAN DAYA 4-BUS 150 kV (MATPOWER / OCTAVE)
mpc.version = '2'; mpc.baseMVA = 100;
mpc.bus = [
    1  3  0            0   0 0 1  1.04 0 150 1 1.05 0.95;
    2  2  20           10  0 0 1  1.02 0 150 1 1.05 0.95;
    3  1  (85 + 0.1*k) 45  0 0 1  1.00 0 150 1 1.05 0.95;
    4  1  (65 + 0.1*k) 35  0 0 1  1.00 0 150 1 1.05 0.95;
];
mpc.gen = [
    1  100  0  120  -60  1.04  100  1  200  0;
    2   75  0   80  -40  1.02  100  1  100  0;
];
mpc.branch = [
    1  2  0.025  0.110  0.030  150  150  150  0  0  1  -360  360;
    1  3  0.030  0.130  0.035  150  150  150  0  0  1  -360  360;
    2  3  0.020  0.095  0.025  150  150  150  0  0  1  -360  360;
    2  4  0.035  0.150  0.040  150  150  150  0  0  1  -360  360;
    3  4  0.040  0.170  0.045  150  150  150  0  0  1  -360  360;
];
% TODO 3.1: Susun Y_bus & jalankan aliran daya (Normal, N-1 trip Line 1-3, dan N-1 + Cap 25 MVAR Bus 3)

%% TAHAP 4 (MINGGU 9-10): HUBUNG SINGKAT 012 & FILTER HARMONISA LC
% TODO 4.1 (Mg 9): Hitung arus gangguan LLL & SLG di Bus 3 (150 kV) + pilih rating Circuit Breaker
% TODO 4.2 (Mg 10): Lakukan FFT harmonisa (I5, I7, I11), hitung THD_I awal,
%                   rancang Filter Pasif LC ordo ke-5 (h=4.85, Q=4 MVAR) & hitung THD_I akhir.
