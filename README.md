<h1 align="center">📊 Salesforce CSV Data Import Suite</h1>

<p align="center">
  Ferramentas desktop desenvolvidas para preparação, transformação, consulta e atualização de dados no Salesforce, automatizando tarefas operacionais e reduzindo ajustes manuais durante processos de importação e manutenção de registros.
</p>

<p align="center">
  A suíte reúne ferramentas independentes para Pessoa Física (PF), Pessoa Jurídica (PJ), geração de consultas SOQL e preparação de dados para atualização de Contracts.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Status-Ativo-success" alt="Status Ativo">
  <img src="https://img.shields.io/badge/Plataforma-Windows-blue" alt="Plataforma Windows">
  <img src="https://img.shields.io/badge/Linguagem-Python-orange" alt="Python">
  <img src="https://img.shields.io/badge/Interface-Tkinter-lightgrey" alt="Tkinter">
  <img src="https://img.shields.io/badge/Integração-Salesforce-00A1E0" alt="Salesforce">
</p>

---

<h2>⬇️ Releases</h2>

<table>
  <thead>
    <tr>
      <th>Versão</th>
      <th>Módulo</th>
      <th>Descrição</th>
      <th>Download</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td>2.0</td>
      <td>PF</td>
      <td>Importação e preparação de dados para PF e PJ</td>
      <td><a href="https://github.com/joaoandradegp-wq/Salesforce-CSV_Data_Import/releases/download/2.0/SF-DataImport.exe">Clique aqui</a></td>
    </tr>
    <tr>
      <td>1.1</td>
      <td>SOQL Generator</td>
      <td>Geração de consultas SOQL por múltiplos IDs ou valores</td>
      <td><a href="https://github.com/joaoandradegp-wq/Salesforce-CSV_Data_Import/releases/download/1.1/SF-SOQL_Generator1.1.exe">Clique aqui</a></td>
    </tr>
    <tr>
      <td>1.0.1</td>
      <td>Update Contract Database</td>
      <td>Preparação de dados para atualização de Contracts</td>
      <td><a href="https://github.com/joaoandradegp-wq/Salesforce-CSV_Data_Import/releases/download/1.0.1/SF-Update_Contract_Database_PF.exe">Clique aqui</a></td>
    </tr>
  </tbody>
</table>

<blockquote>
  <strong>Observação:</strong> SOQL Generator e Update Contract Database são ferramentas independentes dos módulos de importação PF e PJ.
</blockquote>

---

<h2>🧭 Comparativo PF × PJ</h2>

<table>
  <thead>
    <tr>
      <th>Característica</th>
      <th>👤 PF - Pessoa Física (LIVRE)</th>
      <th>🏢 PJ - Pessoa Jurídica (FLEET)</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Relacionamento</strong></td>
      <td>1 Account → 1 Contract / 1 Asset</td>
      <td>1 Account → N Contracts / N Assets</td>
    </tr>
    <tr>
      <td><strong>Operações</strong></td>
      <td>Account: UPDATE (opcional)<br>Contract: INSERT<br>Asset: UPSERT por <code>Placa__c</code></td>
      <td>Contract: INSERT<br>Asset: UPSERT por <code>Placa__c</code></td>
    </tr>
    <tr>
      <td><strong>CSVs disponíveis</strong></td>
      <td>Account, Contract, Asset</td>
      <td>Contract, Asset</td>
    </tr>
    <tr>
      <td><strong>Reserva da 1ª parcela</strong></td>
      <td><code>TRUE</code></td>
      <td><code>false</code></td>
    </tr>
    <tr>
      <td><strong>CPF__pc</strong></td>
      <td>Somente números, com 11 dígitos</td>
      <td>Adiciona <code>0</code> à esquerda quando tem 13 caracteres</td>
    </tr>
    <tr>
      <td><strong>Recursos</strong></td>
      <td>SOQL por CPF</td>
      <td>Vínculo Account × Contract por conta, validação Contract × Asset e SOQL por CNPJ</td>
    </tr>
  </tbody>
</table>

---

<h2>🚀 Como utilizar o Data Import PF/PJ</h2>

<table>
  <thead>
    <tr><th>Passo</th><th>Ação</th></tr>
  </thead>
  <tbody>
    <tr><td>1</td><td>Selecionar o <strong>Produto</strong> (<code>LIVRE</code> para PF ou <code>FLEET</code> para PJ)</td></tr>
    <tr><td>2</td><td>Inserir os Account IDs da organização Salesforce (1 por linha)</td></tr>
    <tr><td>3</td><td>Anexar o arquivo Excel (<code>.xlsx</code> ou <code>.xls</code>)</td></tr>
    <tr><td>4</td><td>Clicar em <strong>Processar e Salvar CSV</strong></td></tr>
    <tr><td>5</td><td>Clicar no objeto desejado para copiar o CSV para a Área de Transferência</td></tr>
    <tr><td>6</td><td>Abrir o Data Import do Salesforce Inspector ou o Data Loader e colar com <code>CTRL + V</code></td></tr>
    <tr><td>7</td><td>Ajustar os campos solicitados pelo Salesforce e executar a operação</td></tr>
  </tbody>
</table>

---

<h2>⚙️ Regras gerais</h2>

<ul>
  <li>A planilha precisa ter abas com os nomes <code>Account</code>, <code>Contract</code> e <code>Ativo</code> (busca por nome parcial).</li>
  <li>A quantidade de Account IDs deve ser igual à quantidade de registros da aba <code>Account</code>. No PF, também das abas <code>Contract</code> e <code>Ativo</code>.</li>
  <li><code>Id</code> de Contract e Asset é removido e <code>AccountId</code> entra como primeira coluna.</li>
  <li><code>Email</code> → <code>Email__c</code> e <code>AreaNegocio__c</code> = <code>Leves</code> (quando as colunas existem).</li>
  <li>Contract: <code>Status</code> = <code>Draft</code> e <code>IRIS_Categoria_Contrato__c</code> = <code>2</code>.</li>
  <li>Asset: <code>RecordType.Name</code> → <code>RecordTypeId</code>.</li>
  <li>Colunas de data (nome com <code>date</code> ou <code>data</code>) em Contract e Asset são convertidas para <code>YYYY-MM-DD</code>.</li>
  <li>Os CSVs são salvos na pasta do Excel, em UTF-8 com BOM, e apagados ao fechar o programa, trocar o produto, anexar outro arquivo ou editar os IDs.</li>
  <li>Os ajustes automáticos aplicados aparecem na mensagem de sucesso.</li>
</ul>

<h3>RecordTypeId por produto</h3>
<table>
  <thead><tr><th>Objeto</th><th>PF (LIVRE)</th><th>PJ (FLEET)</th></tr></thead>
  <tbody>
    <tr><td>Account</td><td><code>0125A0000013RxeQAE</code></td><td><code>0125A0000013RibQAE</code></td></tr>
    <tr><td>Contract</td><td><code>012U6000000OTnFIAW</code></td><td><code>012U6000009ru5eIAA</code></td></tr>
    <tr><td>Asset</td><td><code>012HY0000004NyFYAU</code></td><td><code>012U6000009ru5JIAQ</code></td></tr>
  </tbody>
</table>

<h3>🛡️ Validações de campos</h3>
<p>Em Contract e Asset, se qualquer linha da coluna for inválida, a coluna inteira é renomeada com prefixo <code>_</code> e deixa de ser importada.</p>

<table>
  <thead><tr><th>Campo</th><th>Inválido quando</th></tr></thead>
  <tbody>
    <tr><td><code>IRIS_DataPrimeiroPagamento__c</code></td><td>Preenchido com data inválida ou anterior a 2000</td></tr>
    <tr><td><code>IRIS_Final_da_Placa__c</code></td><td>Preenchido e fora do formato número, placa antiga (<code>AAA-1234</code>) ou Mercosul (<code>AAA1B23</code>)</td></tr>
    <tr><td><code>IRIS_Valor_Mensalidade__c</code></td><td>Vazio, <code>NULL</code> ou zerado</td></tr>
  </tbody>
</table>

<p><strong>ContractTerm:</strong> aceita apenas <code>12</code>, <code>24</code>, <code>36</code> ou <code>48</code>. Valores inválidos são copiados de <code>IRIS_Periodo_Total__c</code>, quando válido lá; se ainda restar linha inválida, a coluna vira <code>_ContractTerm</code>.</p>

<h3>🔧 Renomeações automáticas</h3>
<p>Estes campos recebem o prefixo <code>_</code> para não travar a inserção, podendo ser atualizados depois via UPDATE:</p>
<p><code>ContractNumber</code>, <code>Account.Name</code>, <code>IDExternoAX__c</code>, <code>EndDate</code>, <code>RecordType.DeveloperName</code>, <code>IRIS_Codigo_Status_do_Tanque__c</code> e <code>IRIS_Codigo_Situacao_do_Agendamento__c</code>.</p>

---

<h2>👤 Módulo Pessoa Física (LIVRE)</h2>

<ul>
  <li>1 Account → 1 Contract / 1 Asset, vinculados pelo <code>AccountId</code> na ordem das linhas.</li>
  <li><code>CPF__pc</code>: remove caracteres não numéricos e completa para 11 dígitos, preservando zeros à esquerda.</li>
  <li>Reserva da 1ª parcela (<code>IRIS_CapturaReservaPrimeiraParcela__c</code> e <code>IRIS_ReservaPrimeiraParcela__c</code>): <code>TRUE</code>.</li>
  <li>Botões de CSV: <strong>Account</strong>, <strong>Contract</strong> e <strong>Asset</strong>.</li>
</ul>

---

<h2>🏢 Módulo Pessoa Jurídica (FLEET)</h2>

<ul>
  <li>1 Account → N Contracts / N Assets.</li>
  <li>Com 1 Account ID, todos os registros recebem esse ID. Com mais de um, as contas são identificadas pelo <code>Account.Name</code> da aba <code>Contract</code>, na ordem em que aparecem, e essa ordem precisa ser a mesma da aba <code>Account</code>.</li>
  <li><code>CPF__pc</code>: adiciona <code>0</code> à esquerda quando o valor tem 13 caracteres.</li>
  <li>Reserva da 1ª parcela: <code>false</code>.</li>
  <li>Botões de CSV: <strong>Contract</strong> e <strong>Asset</strong> (o <code>Account.csv</code> também é gerado na pasta).</li>
</ul>

<h3>🔍 Validação Contract × Asset</h3>
<p>Compara <code>IRIS_Contrato__r.IRIS_CodigoContratoMasterLocavia__c</code> (Asset) com <code>IRIS_CodigoContratoMasterLocavia__c</code> (Contract). Se um Asset referenciar um contrato inexistente, o processamento é interrompido. O <code>AccountId</code> do Asset segue o do Contract correspondente.</p>

<h3>ℹ️ Status do Contract</h3>
<p>O programa grava <code>Status = Draft</code>, pois é necessário informar um valor para que o novo registro seja gravado. A conversão de <code>Draft</code> para <code>Activated</code> acontece dentro do Salesforce, na inserção.</p>

---

<h2>🔎 SOQL por CPF / CNPJ</h2>

<p>O botão aparece quando há produto selecionado, arquivo anexado e o campo de Account IDs está vazio. Localiza a aba <code>Account</code> ou <code>Clientes</code>, usa a coluna <code>CPF__pc</code>, padroniza para 11 dígitos, remove duplicidades e copia a consulta para a Área de Transferência.</p>

<pre><code>SELECT Id, Name, CPF__pc
FROM Account
WHERE CPF__pc IN (...)
ORDER BY Name</code></pre>

<blockquote>
  <strong>Atenção:</strong> no PJ, apesar do nome <strong>Gerar SOQL por CNPJ</strong>, o campo usado é <code>CPF__pc</code>, com tratamento para 11 dígitos. Isso não corresponde ao formato convencional de um CNPJ.
</blockquote>

---

<h2>🔎 SOQL Generator</h2>

<p>Ferramenta desktop independente para gerar consultas SOQL a partir de múltiplos IDs ou valores, permitindo selecionar o objeto Salesforce, configurar o campo de filtro e dividir automaticamente as consultas em partes.</p>

<h3>🚀 Como usar</h3>
<table>
  <thead><tr><th>Passo</th><th>Ação</th></tr></thead>
  <tbody>
    <tr><td>1</td><td>Selecionar o objeto Salesforce</td></tr>
    <tr><td>2</td><td>Colar os IDs ou valores no campo de entrada</td></tr>
    <tr><td>3</td><td>Definir a quantidade máxima de valores por parte</td></tr>
    <tr><td>4</td><td>Clicar em <strong>GERAR PARTES</strong></td></tr>
    <tr><td>5</td><td>Selecionar o botão correspondente à parte desejada</td></tr>
    <tr><td>6</td><td>A consulta é copiada para a Área de Transferência</td></tr>
  </tbody>
</table>

<h3>⚙️ Objetos disponíveis</h3>
<table>
  <thead>
    <tr><th>Objeto</th><th>Campos do SELECT</th><th>Campo utilizado no filtro</th></tr>
  </thead>
  <tbody>
    <tr>
      <td><code>IRIS_Cupom__c</code></td>
      <td><code>id</code>, <code>IRIS_Cupom__c</code>, <code>name</code></td>
      <td><code>name</code></td>
    </tr>
    <tr>
      <td><code>Opportunity</code></td>
      <td><code>id</code>, <code>Name</code>, <code>IRIS_CodigoContratoLocavia__c</code>, <code>StageName</code></td>
      <td><code>id</code></td>
    </tr>
    <tr>
      <td><code>Contract</code></td>
      <td><code>id</code>, <code>IRIS_CodigoContratoLocavia__c</code>, <code>Status</code></td>
      <td><code>IRIS_CodigoContratoLocavia__c</code></td>
    </tr>
    <tr>
      <td><code>Asset</code></td>
      <td><code>id</code>, <code>IRIS_NomedoAtivo__c</code>, <code>Placa__c</code></td>
      <td><code>Placa__c</code></td>
    </tr>
  </tbody>
</table>

<h3>🔧 Recursos</h3>
<ul>
  <li>Interface gráfica desenvolvida com Python e Tkinter.</li>
  <li>Seleção de objeto por lista suspensa.</li>
  <li>Entrada de valores separados por espaços, quebras de linha, vírgulas ou ponto e vírgula.</li>
  <li>Limite configurável de valores por consulta, com padrão de <strong>500 valores por parte</strong>.</li>
  <li>Divisão automática dos valores conforme o limite definido.</li>
  <li>Geração de consultas SOQL com os valores entre aspas simples.</li>
  <li>Ordenação dos resultados por <code>CreatedDate DESC</code>.</li>
  <li>Criação dinâmica de botões individuais para cada parte gerada.</li>
  <li>Cópia individual das consultas para a Área de Transferência.</li>
  <li>Limpeza das partes anteriores ao trocar de objeto.</li>
  <li>Validação do objeto selecionado, da entrada de valores e do limite configurado.</li>
</ul>

<h3>📝 Exemplo de consulta - Contract</h3>
<pre><code>SELECT id, IRIS_CodigoContratoLocavia__c, Status
FROM Contract
WHERE IRIS_CodigoContratoLocavia__c IN ('valor1','valor2','valor3')
ORDER BY CreatedDate DESC</code></pre>

<h3>📝 Exemplo de consulta - Asset</h3>
<pre><code>SELECT id, IRIS_NomedoAtivo__c, Placa__c
FROM Asset
WHERE Placa__c IN ('ABC1234','DEF5678')
ORDER BY CreatedDate DESC</code></pre>

---

<h2>🔄 Update Contract Database</h2>

<p>Ferramenta independente para preparação de dados do objeto Contract, com tratamento de planilhas, conversão de campos, comparação de execuções anteriores e geração de arquivo para atualização no Salesforce.</p>

<h3>🚀 Como usar</h3>
<table>
  <thead><tr><th>Passo</th><th>Ação</th></tr></thead>
  <tbody>
    <tr><td>1</td><td>Selecionar o arquivo XLSX</td></tr>
    <tr><td>2</td><td>Processar a planilha</td></tr>
    <tr><td>3</td><td>Os dados são tratados automaticamente</td></tr>
    <tr><td>4</td><td>Uma aba <code>Salesforce</code> é criada</td></tr>
    <tr><td>5</td><td>O arquivo tratado é salvo</td></tr>
  </tbody>
</table>

<h3>🔧 De/Para de campos</h3>
<table>
  <thead><tr><th>Origem</th><th>Salesforce</th></tr></thead>
  <tbody>
    <tr><td>SF Id Contrato</td><td><code>id</code></td></tr>
    <tr><td>Locavia Data de início do contrato</td><td><code>StartDate</code></td></tr>
    <tr><td>Locavia Status Contrato</td><td><code>Status</code></td></tr>
    <tr><td>Data Cancelamento</td><td><code>IRIS_DataCancelamento__c</code></td></tr>
  </tbody>
</table>

<p>As datas são convertidas para o formato <code>YYYY-MM-DD</code>.</p>

<h3>🔄 Mapeamento de Status</h3>
<table>
  <thead><tr><th>Origem</th><th>Salesforce</th></tr></thead>
  <tbody>
    <tr><td>Em Vigência</td><td><code>Activated</code></td></tr>
    <tr><td>Aberto</td><td><code>Draft</code></td></tr>
    <tr><td>Assinado</td><td><code>Draft</code></td></tr>
    <tr><td>Em Assinatura</td><td><code>Draft</code></td></tr>
    <tr><td>Demais valores</td><td>Permanecem inalterados</td></tr>
  </tbody>
</table>

<p>A aba <code>Salesforce</code> gerada contém os campos <code>id</code>, <code>StartDate</code>, <code>Status</code> e <code>IRIS_DataCancelamento__c</code>.</p>

<h3>📊 Comparação com execução anterior</h3>
<p>Quando existe uma execução anterior, os registros são comparados pelo campo <code>id</code>, considerando <code>StartDate</code>, <code>Status</code> e <code>IRIS_DataCancelamento__c</code>.</p>

<p>São apresentados:</p>
<ul>
  <li>Total de registros.</li>
  <li>Novos registros.</li>
  <li>Registros atualizados.</li>
</ul>

<h3>📝 Log de execução</h3>
<p>As informações são registradas em <code>log_atualizacoes.txt</code>, incluindo data da execução, total de registros, novos registros e registros atualizados.</p>

<h3>📁 Arquivo de saída</h3>
<p>O arquivo tratado é salvo no formato <code>DD-MM-AAAA.xlsx</code>.</p>

---

<h2>📦 Dependências</h2>
<table>
  <thead><tr><th>Ferramenta</th><th>Dependências</th></tr></thead>
  <tbody>
    <tr><td>Data Import PF/PJ</td><td>Python · Tkinter · Pandas</td></tr>
    <tr><td>SOQL Generator</td><td>Python · Tkinter</td></tr>
    <tr><td>Update Contract Database</td><td>Python · Tkinter · openpyxl</td></tr>
  </tbody>
</table>

---

<p align="center">
  Automatizando a preparação, higienização, consulta e atualização de dados para Salesforce. ☁️
</p>
