#!/usr/bin/gnuplot

# Configuración de salida (preparado para exportación a LaTeX)
set terminal pdfcairo size 8,5 font "Arial,11" linewidth 1.5 rounded dashed
set output "benchmark_global.pdf"

# Título y etiquetas
set title "Comparativa Global de Rendimiento (LatticeMath-x64 vs CPolymul)" font "Arial-Bold,13"
set xlabel "Grado del Polinomio (n)" font "Arial-Bold,11" offset 0,-0.5
set ylabel "Latencia Computacional (kCyc) - Log Scale" font "Arial-Bold,11" offset -1,0

# Escala Logarítmica para absorber las brechas de rendimiento
set logscale y 10
set format y "10^{%L}"
set yrange [50:30000]

# Configuración del Grid y Estilo
set grid y lc rgb "#DDDDDD" lw 1 lt 0
set style data linespoints
set key outside right top spacing 1.2 font "Arial,10" box lw 1 lc rgb "#CCCCCC"

# Paleta de Colores Profesional (LatticeMath-x64: Colores sólidos, CPolymul: Colores apagados con trazo punteado)
set style line 1  lc rgb "#E74C3C" lw 2.5 pt 7 ps 0.8 title "Schoolbook (LM-x64)"
set style line 11 lc rgb "#E74C3C" lw 1.5 pt 6 ps 0.8 dt 2 title "Schoolbook (Ref)"

set style line 2  lc rgb "#E67E22" lw 2.5 pt 5 ps 0.8 title "Karatsuba (LM-x64)"
set style line 12 lc rgb "#E67E22" lw 1.5 pt 4 ps 0.8 dt 2 title "Karatsuba (Ref)"

set style line 3  lc rgb "#F1C40F" lw 2.5 pt 9 ps 0.8 title "Toom-Cook (LM-x64)"
set style line 13 lc rgb "#F1C40F" lw 1.5 pt 8 ps 0.8 dt 2 title "Toom-Cook (Ref)"

set style line 4  lc rgb "#9B59B6" lw 2.5 pt 11 ps 0.8 title "Winograd (LM-x64)"
set style line 14 lc rgb "#9B59B6" lw 1.5 pt 10 ps 0.8 dt 2 title "FFT (Ref vs Winograd)"

set style line 5  lc rgb "#3498DB" lw 2.5 pt 13 ps 0.8 title "NTT (LM-x64)"
set style line 15 lc rgb "#3498DB" lw 1.5 pt 12 ps 0.8 dt 2 title "NTT (Ref)"

set style line 6  lc rgb "#2ECC71" lw 3.0 pt 15 ps 1.0 title "CRT-Polymul (LM-x64)"
set style line 16 lc rgb "#2ECC71" lw 1.5 pt 14 ps 0.8 dt 2 title "FFT (Ref vs CRT)"

# Eje X discreto
set xtics ("256" 1, "512" 2, "1024" 3)

# Data block en línea
$Data << EOD
# n_idx n_label SB_ref SB_lm K_ref K_lm TC_ref TC_lm NTT_ref NTT_lm FFT_ref Win_lm CRT_lm
1       256     1420   436    850   192  920    192   380     144    390     106    180
2       512     5800   1644   2900  583  3100   691   850     298    870     320    271
3       1024    24500  6742   12400 1778 10800  1602  1850    661    1900    998    565
EOD

# Generación del gráfico
plot $Data using 1:3  ls 11, \
     $Data using 1:4  ls 1,  \
     $Data using 1:5  ls 12, \
     $Data using 1:6  ls 2,  \
     $Data using 1:7  ls 13, \
     $Data using 1:8  ls 3,  \
     $Data using 1:11 ls 14, \
     $Data using 1:12 ls 4,  \
     $Data using 1:9  ls 15, \
     $Data using 1:10 ls 5,  \
     $Data using 1:11 ls 16, \
     $Data using 1:13 ls 6
