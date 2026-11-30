# Página pessoal de Victor G. Alcantara

Site estático em Quarto, em português, inglês e francês. Cada idioma contém a página completa, com menu que navega para suas seções. Não há dependência de banco de dados, serviço de hospedagem pago ou chave de API.

## Arquivos para editar

- `index.qmd`: conteúdo em português.
- `en.qmd` e `fr.qmd`: versões em inglês e francês.
- `assets/style.css`: tipografia, cores, espaçamento e comportamento responsivo.
- `assets/site.js`: menu, redes sociais e preservação da seção ao trocar idioma.
- `assets/foto-mec.png`: foto fornecida, preservada integralmente; o enquadramento é feito pelo CSS.
- `cv/`: cópias dos três QMDs, preâmbulo e PDFs do currículo.
- `_quarto.yml`: configuração da renderização.
- `.github/workflows/pages.yml`: publicação no GitHub Pages a partir de `main`.

Os conteúdos das páginas estão em blocos HTML explícitos nos QMDs, permitindo editar textos, links e seções sem executar R ou Python. Preserve os atributos `id`, que são os destinos do menu. Os currículos usam Markdown e pequenos comandos LaTeX para alinhar as datas.

## Currículos: fonte principal

As fontes principais editáveis estão nas pastas solicitadas:

```text
D:/OneDrive/0_pers/1_docs/myself/1_cv/0_cv/cv-pt/victor-alcantara-pt.qmd
D:/OneDrive/0_pers/1_docs/myself/1_cv/0_cv/cv-en/victor-alcantara-en.qmd
D:/OneDrive/0_pers/1_docs/myself/1_cv/0_cv/cv-fr/victor-alcantara-fr.qmd
```

Cada pasta contém `cv-style.tex` e o PDF correspondente. Nenhum currículo anterior foi sobrescrito. Edite o QMD do idioma e, se necessário, o `cv-style.tex` da mesma pasta. O estilo usa A4, fonte Latin Modern Roman, linhas sob os títulos, datas à direita e hiperlinks azuis, inspirado no currículo de Laia Navarro-Sola.

Para atualizar os três PDFs, copiá-los para o site e renderizar a página:

```powershell
./build.ps1
```

Para atualizar somente o site:

```powershell
./build.ps1 -SkipCV
```

Em outro computador, sem as pastas externas, o script utiliza os QMDs de `cv/`. Ele requer Quarto e uma distribuição LaTeX com XeLaTeX, a fonte Latin Modern Roman e os pacotes Babel para português, inglês e francês. Na máquina de criação foram usados Quarto 1.8.25 e TinyTeX/TeX Live 2026.

Para renderizar um único currículo, abra sua pasta no terminal e execute `quarto render victor-alcantara-pt.qmd --to pdf`, ajustando o idioma.

## Pré-visualização

`quarto preview` inicia uma prévia local. Também é possível abrir `_site/index.html` diretamente após renderizar. Fontes, ícones e foto são locais. O conteúdo principal e os PDFs permanecem acessíveis sem serviços externos; os links de publicações levam às páginas dos editores.

## Publicar no GitHub Pages

1. Crie um repositório no GitHub, por exemplo `victor-personal`, e adicione esta pasta pelo GitHub Desktop. Os arquivos da pasta devem ficar na raiz do repositório.
2. Faça commit e publique a branch `main`, incluindo os PDFs de `cv/`. A pasta `_site/` é gerada e não precisa ser versionada.
3. No repositório, abra **Settings → Pages → Build and deployment → Source → GitHub Actions**.
4. Execute o workflow **Publish Quarto website** na aba **Actions**, ou faça um novo push em `main`.
5. Consulte a URL exibida pelo deployment. Para um repositório chamado `victor-personal` na conta `victorgalcantara`, a URL esperada é `https://victorgalcantara.github.io/victor-personal/`.

Se preferir a raiz `https://victorgalcantara.github.io/`, use o nome de repositório `victorgalcantara.github.io`. Todos os caminhos internos são relativos e funcionam nas duas opções. Este pacote não criou nem publicou um repositório remoto.

O workflow renderiza as páginas e publica os PDFs já presentes em `cv/`. Ao editar um currículo, rode `build.ps1` antes do commit para atualizar também o PDF publicado.

Documentação: [GitHub Pages com Actions](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages) e [Quarto no GitHub Pages](https://quarto.org/docs/publishing/github-pages.html).

## Conteúdo e fontes

O currículo fornecido, atualizado em abril de 2026, foi confrontado com páginas de periódicos e com a documentação recente dos projetos. Consulte `NOTAS-DE-CONTEUDO.md` para decisões bibliográficas e limites. Não foram incluídos microdados, credenciais, telefone pessoal ou arquivos institucionais internos.

O botão Gmail abre uma composição para o e-mail profissional informado no CV, `victorgalcantara@usp.br`. Para substituí-lo, altere os links `mail.google.com`, `mailto:` e o texto do contato nas três páginas e nos três currículos.

## Créditos

- Tipografia do site: Montserrat, sob SIL Open Font License (licença em `assets/fonts/OFL.txt`).
- Ícones acadêmicos: Academicons, SIL OFL; GitHub e Gmail: Simple Icons, CC0. Marcas pertencem aos respectivos titulares.
- Foto: arquivo fornecido por Victor Gabriel Alcantara.
- Referências de desenho: [Laia Navarro-Sola](https://www.laianavarrosola.com/) e [Adriano Senkevics](https://sites.google.com/view/asenkevics/).
