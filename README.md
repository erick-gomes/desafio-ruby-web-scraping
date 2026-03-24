# Desafio Ruby: Web Scraping

Este projeto realiza uma requisição HTTPS para https://example.com, faz o parse do HTML com Nokogiri e exibe o primeiro elemento `p` encontrado na página.

## Requisitos

- Ruby 3.4 ou superior
- Bundler

## Instalação

1. Instale as dependências:

```bash
bundle install
```

## Execução

1. Execute o script principal:

```bash
ruby main.rb
```

## O que o script faz

1. Cria uma conexão HTTPS com validação de certificado.
2. Faz uma requisição GET para a página inicial de example.com.
3. Interrompe a execução caso a resposta não seja de sucesso.
4. Faz o parse do HTML retornado.
5. Exibe o primeiro elemento `p` da página.

## Estrutura do projeto

- `main.rb`: script principal do scraping.
- `Gemfile`: dependências do projeto.

## Observações

Em alguns ambientes Windows, erros de certificado SSL podem ocorrer devido à cadeia de certificados local. Se isso acontecer, valide se o Ruby e os certificados da máquina estão atualizados.
