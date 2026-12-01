# Frutisabor Pedidos — plano de execução

## Base (pronta em 01/12/2026)
- Supabase: org **Frutisabor** (grátis), projeto **frutisabor-pedidos** — ref `ilvqqvuebcczxpexaozu`, região Américas.
- Tabela `public.pedidos` criada por `supabase-schema.sql` (RLS liberado para anon, realtime). CRUD testado via REST: ok.
- `config.js` tem a URL e a chave **anon** (pública por design). A `service_role` nunca entra no projeto.
- Logo: `logo-original.png` (verde escuro + anel amarelo).
- Obs.: o Google Tradutor do Chrome quebra o painel do Supabase — desativar tradução para supabase.com.

## O app (um `index.html` + `config.js` + logo, sem build)
- Mobile-first, verde/branco com amarelo do logo, botões grandes.
- supabase-js v2 via CDN, versão fixa; assinatura realtime na tabela `pedidos`.
- Topo: logo · abas **Pedidos | Concluídos** · botão **+ Novo pedido**.

### Novo pedido
1. Textarea → colar mensagem da Celina → "Ler pedido".
2. Parser:
   - `PEDIDO DE VENDA Nº 0009 — ...` → `numero` = 0009, resto da linha → `cabecalho` (ex.: Pix comprovado).
   - `Cliente: X — recebe Y` → `cliente`, `recebe`.
   - `Entrega: ...` → `entrega` (destacar "HORÁRIO").
   - Itens: `^\d+\s*-\s*(nome): (qtd) (unid) ((origem))` → `{produto, qtd, unid, grupo, checado:false, outro_fornecedor:null}`; origem contém "Frutisabor" → grupo `box` (Nosso box), senão `parceiro` (não mostrar "Ana compra").
   - Linha com R$ → `totais` (mostrar).
   - Linha com ⚠️/AGUARDANDO PAGAMENTO → `avisos` (caixa amarela, sem check).
   - Linhas não reconhecidas → aparecem na prévia para corrigir.
3. Prévia editável (cliente, entrega, itens: editar/remover/adicionar) → Salvar.
4. Mesmo `numero` já existente → atualiza, preservando `checado`/`outro_fornecedor` dos itens com mesmo produto.

### Cartão (aba Pedidos)
- Cabeçalho: cliente, Nº, recebe, entrega; totais; avisos amarelos.
- Grupos "Nosso box" e "Parceiro"; item = qtd grande + nome; check grande; marcado = riscado.
- Contador "x/y itens"; botão por item "peguei em outro fornecedor" (campo texto).
- Botão **Concluir** → modal "Confira se todos os itens estão no carro"; se houver itens sem check, listá-los em vermelho + botões **Voltar** / **Continuar mesmo assim**.

### Concluídos
- Mostra faltantes marcados, botão **Reabrir**.
- Some após 2 dias úteis (filtrar na exibição; apagar do banco os mais antigos).

## Publicação
- Repositório GitHub público `frutisabor-pedidos` (confirmar conta com o usuário antes de criar) → GitHub Pages.
- Teste real: celular do usuário lança, celular do Ithalo marca, ver sync ao vivo. Instruções "Adicionar à tela inicial".
