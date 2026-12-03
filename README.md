# RM Pinturas — Sistema Web de Orçamento Online

Sistema web desenvolvido para automatizar a elaboração de orçamentos de pintura profissional, permitindo que clientes simulem valores, prazos e condições de pagamento em tempo real e enviem o pedido pronto via WhatsApp.

---

## 🎯 Problema e Solução

* **O Problema:** O atendimento manual pelo WhatsApp gerava demora no retorno, sobrecarga em pedidos simultâneos e risco de erros de cálculo.
* **A Solução:** Uma aplicação web responsiva onde o cliente realiza o cadastro, escolhe os serviços desejados, informa as metragens, visualiza o orçamento calculado na hora e envia a proposta formatada diretamente para o prestador.

---

## ✨ Funcionalidades

* **Apresentação de Serviços:** Exibição das categorias de pintura (*Interna, Externa, Pisos e Fachadas*) e formas de contato.
* **Cadastro de Clientes:** Validação de dados (nome, telefone e e-mail) com registro automático no banco de dados MySQL (incluindo IP e data/hora de acesso).
* **Simulador Multi-categoria:**
  * Combinação de serviços de diferentes categorias em um mesmo orçamento;
  * Cálculo automático de **mão de obra + materiais** por $m^2$ ou metro linear ($m$);
  * Opção de orçamento **Sem Nota Fiscal** ou **Com Nota Fiscal (+6%)**;
  * Cálculo automático de **5% de desconto à vista** sobre o valor do serviço;
  * **Estimativa de prazo** em dias úteis com margem de segurança de 30%.
* **Envio pelo WhatsApp:** Geração de mensagem estruturada com os dados do cliente, serviços selecionados, valores e prazo para fechamento via `wa.me`.

---

## 🛠️ Tecnologias Utilizadas

* **Front-end:** HTML5, CSS3, Tailwind CSS e JavaScript (ES6+).
* **Back-end:** JavaServer Pages (JSP) com JDBC.
* **Banco de Dados:** MySQL (`utf8mb4`).
* **Servidor:** Apache Tomcat (XAMPP).

---

## 🗄️ Banco de Dados

Execute o script SQL abaixo no MySQL para criar o banco de dados e a tabela utilizados pelo sistema:
