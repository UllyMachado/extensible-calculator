# Calculadora Extensível 🧮

Uma moderna calculadora desenvolvida com [Flutter](https://flutter.dev/), construída com uma arquitetura flexível que permite a adição contínua de novas operações e fluxos lógicos independentes, de forma elegante e adaptável!

## Recursos & Funcionalidades

- **Design Responsivo Avançado**: A interface não depende de listas de rolagem engessadas. Construída com um motor de redimensionamento dinâmico (`Expanded`, `Column`, `Row`), o teclado da calculadora preenche harmoniosamente qualquer tela, esticando de celulares pequenos até a tela máxima de monitores em desktops.
- **Ações Matemáticas Básicas**: `+`, `-`, `×`, `÷`.
- **Ações Avançadas e Unárias**: Como por exemplo `√` (Raiz Quadrada).
- **Solver da Fórmula de Bhaskara**: Sistema que abre um Dialog elegante coletando os 3 coeficientes principais (`a`, `b`, `c`) e calcula diretamente raízes reaus, invalidando valores absurdos e isolando suas execuções.
- **Histórico de Expressão Visível**: Monitora e exibe cada número e operador computados acima do resultado da calculadora antes de "zerar" a variável em memória.
- **Dark Theme Elegante**: Aparelho estilizado utilizando uma paleta de cores contemporânea `Navy / Slate Blue` com feedback visual imersivo de _hover text_ `#F26A4B` (Laranja quente) nos botões interativos no desktop/web da aplicação.

## Arquitetura 

O projeto adota uma arquitetura baseada em Clean Architecture e SOLID:
- `lib/src/calculator/domain`: Mantém implementações fundamentais agnósticas à plataforma, como `Operation`, cujas classes herdam a lógica isoladamentos de outras dependências do projeto.
- `lib/src/calculator/logic`: O coração/cérebro do estado. Como e em que momento os dígitos e histórico serão apresentados pelas gerencias do `Provider` no Dart.
- `lib/src/calculator/presentation`: A camada estrita ligada à montagem responsiva de botões de UI e a própria tela geral interagindo ao final.

Qualquer desenvolvedor futuro conseguiria adicionar a função de **Logaritmos**, ou **Módulo**, criando apenas um arquivo contendo um nó de classe em `domain/operations`, anexando na `registry`, e o widget de botão seria engolido perfeitamente sem precisar reescrever as views do layout principal.

## Primeiros Passos

1. **Requisitos Mínimos**: Certifique-se de que o ecossistema [Flutter 3.x e Dart SDK](https://flutter.dev/docs/get-started/install) formam seu ambiente operacional.
2. Inicie conectando-se ao diretório interno do clone deste repósitorio.
3. Instale/atualize suas dependências a partir do diretório raiz rodando o comando:
   ```bash
   flutter pub get
   ```
4. Suba o projeto no emulador Android ou plataforma Desktop do seu gosto com o comando:
   ```bash
   flutter run
   ```

## Testes Técnicos Automáticos

Este projeto é desenvolvido através do paradigma TDD (Test-Driven Development). Para experimentar as instâncias de garantia do software que certificam desde os comportamentos matemáticos até a infraestrutura do layout visual:
```bash
flutter test
```

## Paleta da Interface (Cores)
- **#0E1826** App background / Scaffold Base
- **#012340** Nuvem Clássica dos Números (`0` ao `9`) 
- **#2E4959** Entradas Elementares (`+`, `-`, `÷`, `x`)
- **#687E8C** Botões de Controle e Acesso de Operações Auxiliares (`C`, `=`, `Bhaskara`)
- **#F2F2F2** Texts e Números Color / Default Foreground.
- **#F26A4B** Foco e Hover da Interface (Desktop Pointers).

---
*Este aplicativo é mantido internamente e construído via Flutter no ecossistema Dart.*
