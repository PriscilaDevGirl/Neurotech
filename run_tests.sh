#!/bin/bash
# Script para executar os testes do Robot Framework e gerar relatórios analíticos.

# Comando principal de execução
# --outputdir: Especifica a pasta para relatórios (Saídas Analíticas)
# -d: Forma abreviada de --outputdir
robot -d Results Tests/cep_validation.robot

# Abrir o relatório principal após a execução (Opcional, mas útil)
echo "---------------------------------------------------------"
echo "Execução concluída. Saídas Analíticas geradas em: Results/"
echo "Abrindo o relatório principal..."
# Exemplo para sistemas Linux/MacOS:
# open Results/log.html
# Exemplo para Windows (PowerShell):
# Start-Process Results/log.html
echo "Verifique os arquivos log.html e report.html na pasta Results para detalhes."