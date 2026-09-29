# DESIGN — Modelos IFF Architecture & Design Rules

## 1. Arquitetura Modular

```mermaid
graph TD
    Root["modelos/"] --> Classes["classes-iff/ (Fontes Canônicas .cls)"]
    Root --> Make["Makefile (Orquestrador Raiz)"]
    Classes --> Artigo["iffartigo.cls"]
    Classes --> Tese["ifftese.cls"]
    Classes --> Poster["iffposter.cls"]
    Classes --> Slides["iffslides.cls"]
    Artigo --> MArtigo["modelo-artigo/"]
    Tese --> MTCC["modelo-tcc/"]
    Tese --> MRel["modelo-relatorio/"]
    Poster --> MBanner["modelo-banner/"]
    Slides --> MSlides["modelo-slides/"]
```

---

## 2. Princípios de Design dos Modelos

1. **Separação de Conteúdo e Layout:**
   - Metadados institucionais (autor, orientador, campus, título) são isolados em `metadados/`.
   - O corpo do texto reside em seções (`secoes/` ou `capitulos/`).
2. **Conformidade ABNT e Identidade Visual:**
   - Padronização rigorosa de fontes (Arial/Times), margens e elementos pré e pós-textuais de acordo com o manual do IFF.
3. **Autonomia de Cada Modelo:**
   - Cada pasta de modelo possui referências locais para a respectiva classe ou importa de `classes-iff/`.
