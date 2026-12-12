# Server Stats

Script em Bash que analisa estatísticas básicas de performance de um servidor Linux.

Projeto do roadmap.sh: https://roadmap.sh/projects/server-stats

## O que o script mostra

**Requisitos principais**
- Uso total de CPU
- Uso total de memória (livre vs. usada, com porcentagem)
- Uso total de disco (livre vs. usado, com porcentagem)
- Top 5 processos por uso de CPU
- Top 5 processos por uso de memória

**Extras (stretch goals)**
- Versão do sistema operacional
- Uptime
- Load average
- Quantidade de usuários logados

## Como usar

```bash
git clone https://github.com/IsabelaaTeixeira/roadmap-sh-projects.git
cd roadmap-sh-projects/server-stats
chmod +x server-stats.sh
./server-stats.sh
```

## Exemplo de saída

```
==========================================
      RELATÓRIO DE PERFORMANCE DO SERVIDOR
==========================================

[+] Informações Gerais:
Sistema Operacional: Ubuntu 24.04 LTS
...
[+] Uso Total de CPU:
CPU em uso: 3.2%
...
```

## Ferramentas utilizadas

`top`, `free`, `df`, `ps`, `uptime`, `who`, `awk`, `sed`, `grep`

## Requisitos

Qualquer distribuição Linux com os comandos acima (presentes por padrão na maioria delas).
