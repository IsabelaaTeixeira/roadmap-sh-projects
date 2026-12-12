#!/bin/bash

echo "=========================================="
echo "      RELATÓRIO DE PERFORMANCE DO SERVIDOR"
echo "=========================================="

# --- STRETCH GOALS (Informações Extras) ---
echo -e "\n[+] Informações Gerais:"
echo "Sistema Operacional: $(grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2)"
echo "Tempo de Atividade (Uptime): $(uptime -p)"
echo "Load Average: $(uptime | awk -F'load average:' '{ print $2 }')"
echo "Usuários Logados: $(who | wc -l)"

# --- REQUISITOS PRINCIPAIS ---
echo -e "\n[+] Uso Total de CPU:"
# Pega o valor de idle (id) e subtrai de 100
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/")
CPU_USAGE=$(awk "BEGIN {print 100 - $CPU_IDLE}")
echo "CPU em uso: ${CPU_USAGE}%"

echo -e "\n[+] Uso de Memória:"
free -m | awk 'NR==2{
    used_pct = $3 * 100 / $2;
    free_pct = $4 * 100 / $2;
    printf "Total: %sMB | Usada: %sMB (%.2f%%) | Livre: %sMB (%.2f%%)\n", $2, $3, used_pct, $4, free_pct
}'

echo -e "\n[+] Uso de Disco (Total):"
df -h --total | awk '/^total/ {
    printf "Total: %s | Usado: %s (%s) | Disponível: %s\n", $2, $3, $5, $4
}'

echo -e "\n[+] Top 5 Processos por CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo -e "\n[+] Top 5 Processos por Memória:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

echo -e "\n=========================================="
