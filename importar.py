import csv
import requests # Biblioteca para fazer as requisições HTTP

url = 'http://localhost:3000/produtos'

# Abre o arquivo CSV
with open('baterias.csv', mode='r', encoding='utf-8') as arquivo:
    leitor = csv.DictReader(arquivo)
    
    # Passa linha por linha
    for linha in leitor:
        dados = {
            "nome": linha['nome'],
            "quantidade": int(linha['quantidade'])
        }
        
        # Envia para a sua API Node.js
        resposta = requests.post(url, json=dados)
        print(f"Enviado: {dados['nome']} | Resposta da API: {resposta.status_code}")