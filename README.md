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

<h2>🆕 Novidades da versão 2.0</h2>

<table>
  <thead>
    <tr><th>Item</th><th>O que mudou</th></tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>Aplicativo único</strong></td>
      <td>Os módulos PF e PJ foram unificados em um só programa (<code>SF-DataImport.exe</code>). A escolha é feita pela lista <strong>Produto</strong>: <strong>LIVRE</strong> (PF) ou <strong>FLEET</strong> (PJ).</td>
    </tr>
    <tr>
      <td><strong>Configuração por produto</strong></td>
      <td><code>RecordTypeId</code> de Account/Contract/Asset, valor de reserva da 1ª parcela, rótulo do documento (CPF/CNPJ), texto do campo de IDs, botões de CSV e painel de observações passam a depender do produto selecionado.</td>
    </tr>
    <tr>
      <td><strong>Título da janela</strong></td>
      <td>Exibe o produto e a versão do programa no título da janela.</td>
    </tr>
    <tr>
      <td><strong>Vínculo Account × Contract (FLEET)</strong></td>
      <td>Os <code>AccountId</code> deixam de ser repetidos em ciclo e passam a ser atribuídos por conta, agrupando os Contracts pelo <code>Account.Name</code>. A ordem das contas na aba <code>Contract</code> precisa ser a mesma da aba <code>Account</code>, e a divergência é apontada com detalhes.</td>
    </tr>
    <tr>
      <td><strong>AccountId do Asset (FLEET)</strong></td>
      <td>Passa a seguir o <code>AccountId</code> do Contract ao qual o Asset pertence (via código de contrato master).</td>
    </tr>
    <tr>
      <td><strong>Novas validações de campos</strong></td>
      <td><code>IRIS_DataPrimeiroPagamento__c</code>, <code>IRIS_Final_da_Placa__c</code> e <code>IRIS_Valor_Mensalidade__c</code> são validados; se houver linha inválida, a coluna inteira é renomeada com prefixo <code>_</code> para não ser importada.</td>
    </tr>
    <tr>
      <td><strong>ContractTerm</strong></td>
      <td>Só aceita <code>12</code>, <code>24</code>, <code>36</code> ou <code>48</code>. Valores fora disso são recuperados de <code>IRIS_Periodo_Total__c</code>, quando válido lá; caso contrário a coluna é renomeada para <code>_ContractTerm</code>.</td>
    </tr>
    <tr>
      <td><strong>Relatório de ajustes</strong></td>
      <td>A mensagem de sucesso lista todos os ajustes automáticos aplicados.</td>
    </tr>
    <tr>
      <td><strong>Limpeza automática de CSVs</strong></td>
      <td>Os CSVs gerados são apagados ao fechar o programa, trocar de produto, anexar outro arquivo ou editar os IDs.</td>
    </tr>
    <tr>
      <td><strong>Contador de IDs</strong></td>
      <td>Novo contador ao lado do campo de Account IDs, atualizado ao colar ou digitar.</td>
    </tr>
    <tr>
      <td><strong>Botões de CSV por produto</strong></td>
      <td>LIVRE exibe <code>Account</code>, <code>Contract</code> e <code>Asset</code>; FLEET exibe <code>Contract</code> e <code>Asset</code>.</td>
    </tr>
    <tr>
      <td><strong>SOQL por documento</strong></td>
      <td>O botão só aparece com produto selecionado, arquivo anexado e campo de IDs vazio; o rótulo muda entre <strong>CPF</strong> e <strong>CNPJ</strong>.</td>
    </tr>
    <tr>
      <td><strong>Codificação dos CSVs</strong></td>
      <td>UTF-8 com BOM (<code>utf-8-sig</code>).</td>
    </tr>
  </tbody>
</table>

<h3>🗑️ Regras documentadas antes e que não existem mais no código</h3>
<ul>
  <li>Conversão do Status do Asset (<code>Disponível</code> / <code>Alugado</code> → <code>Locado</code>) no PF/LIVRE.</li>
  <li>Conversão de valor <code>0</code> para vazio em Contract no PJ/FLEET.</li>
  <li>Preenchimento do <code>Id</code> de Contract e Asset com o ID da Conta: agora a coluna <code>Id</code> é removida dessas abas.</li>
</ul>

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
      <td><strong>Foco</strong></td>
      <td>Preparação de dados de clientes Pessoa Física</td>
      <td>Preparação de Contracts e Assets de clientes Pessoa Jurídica</td>
    </tr>
    <tr>
      <td><strong>Objetos</strong></td>
      <td>Account, Contract, Asset</td>
      <td>Account, Contract, Asset</td>
    </tr>
    <tr>
      <td><strong>Relacionamento</strong></td>
      <td>1 Account → 1 Contract / 1 Asset</td>
      <td>1 Account → N Contracts / N Assets</td>
    </tr>
    <tr>
      <td><strong>Operações</strong></td>
      <td>Account: UPDATE (opcional) · Contract: INSERT · Asset: UPSERT por <code>Placa__c</code></td>
      <td>Contract: INSERT · Asset: UPSERT por <code>Placa__c</code></td>
    </tr>
    <tr>
      <td><strong>Botões de CSV</strong></td>
      <td>Account, Contract e Asset</td>
      <td>Contract e Asset</td>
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
      <td><strong>Tratamento do <code>CPF__pc</code></strong></td>
      <td>Remove não numéricos e completa para 11 dígitos</td>
      <td>Remove espaços e adiciona <code>0</code> à esquerda quando tem 13 caracteres</td>
    </tr>
    <tr>
      <td><strong>Distribuição do <code>AccountId</code></strong></td>
      <td>Direta, na ordem das linhas (1:1)</td>
      <td>Por conta, agrupando pelo <code>Account.Name</code> da aba Contract</td>
    </tr>
    <tr>
      <td><strong>Validação Contract × Asset</strong></td>
      <td>Não se aplica</td>
      <td>Sim, por código de contrato master</td>
    </tr>
    <tr>
      <td><strong>SOQL</strong></td>
      <td>Gerar SOQL por <strong>CPF</strong></td>
      <td>Gerar SOQL por <strong>CNPJ</strong></td>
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
    <tr><td>3</td><td>Clicar em <strong>Anexar Arquivo</strong> e selecionar o Excel (<code>.xlsx</code> ou <code>.xls</code>)</td></tr>
    <tr><td>4</td><td>Clicar em <strong>Processar e Salvar CSV</strong> e conferir os ajustes automáticos exibidos</td></tr>
    <tr><td>5</td><td>Clicar no botão do objeto desejado para copiar o CSV para a Área de Transferência</td></tr>
    <tr><td>6</td><td>Abrir o Data Import do Salesforce Inspector ou o Data Loader</td></tr>
    <tr><td>7</td><td>Colar os dados com <code>CTRL + V</code>, quando aplicável</td></tr>
    <tr><td>8</td><td>Ajustar os campos solicitados pelo Salesforce e executar a operação</td></tr>
  </tbody>
</table>

<blockquote>
  <strong>Dica:</strong> para descobrir os Account IDs a partir dos documentos da planilha, selecione o produto, anexe o arquivo e <strong>deixe o campo de IDs vazio</strong>. O botão <strong>Gerar SOQL por CPF/CNPJ</strong> será exibido.
</blockquote>

<h3>🖥️ Observações exibidas na interface</h3>
<table>
  <thead><tr><th>Produto</th><th>Texto do painel</th></tr></thead>
  <tbody>
    <tr>
      <td><strong>LIVRE</strong></td>
      <td>
        1- Account → UPDATE (opcional)<br>
        2- Contract → INSERT<br>
        3- Asset → UPSERT → <code>Placa__c</code>
      </td>
    </tr>
    <tr>
      <td><strong>FLEET</strong></td>
      <td>
        1- Contract → INSERT<br>
        2- Asset → UPSERT → <code>Placa__c</code><br>
        Obs: FLEET converte automático a inserção do Status "Draft" para "Ativo", no Contrato.<br>
        Obs: com mais de 1 conta, as abas Account e Contract precisam estar na mesma ordem.
      </td>
    </tr>
  </tbody>
</table>

---

<h2>⚙️ Comportamento geral do Data Import</h2>

<h3>Leitura de planilha</h3>
<p>Aceita arquivos <code>.xlsx</code> e <code>.xls</code>. As abas são localizadas por nome parcial, sem diferenciar maiúsculas de minúsculas, e é obrigatório existir uma aba contendo <code>Account</code>, uma contendo <code>Contract</code> e uma contendo <code>Ativo</code>.</p>

<h3>Validações de quantidade</h3>
<ul>
  <li>A quantidade de Account IDs informados deve ser igual à quantidade de registros da aba <code>Account</code> (LIVRE e FLEET).</li>
  <li>No LIVRE, as abas <code>Contract</code> e <code>Ativo</code> também precisam ter a mesma quantidade de registros que os IDs informados.</li>
  <li>É necessário informar ao menos um Account ID e anexar o arquivo; o produto também é obrigatório.</li>
</ul>

<h3>Regras comuns aos dois produtos</h3>
<table>
  <thead><tr><th>Item</th><th>Regra</th></tr></thead>
  <tbody>
    <tr><td><code>Id</code> do Contract e do Asset</td><td>Coluna removida</td></tr>
    <tr><td><code>AccountId</code></td><td>Inserido como primeira coluna de Contract e Asset</td></tr>
    <tr><td>Account</td><td><code>Id</code> recebe os Account IDs informados; <code>Email</code> → <code>Email__c</code>; <code>RecordTypeId</code> conforme o produto; <code>AreaNegocio__c</code> = <code>Leves</code> (quando a coluna existe)</td></tr>
    <tr><td>Contract</td><td><code>Status</code> = <code>Draft</code>; <code>IRIS_Categoria_Contrato__c</code> = <code>2</code>; <code>RecordTypeId</code> conforme o produto</td></tr>
    <tr><td>Reserva da 1ª parcela</td><td><code>IRIS_CapturaReservaPrimeiraParcela__c</code> e <code>IRIS_ReservaPrimeiraParcela__c</code> recebem o valor do produto (quando as colunas existem)</td></tr>
    <tr><td>Datas</td><td>Colunas cujo nome contém <code>date</code> ou <code>data</code>, em Contract e Asset, são convertidas para <code>YYYY-MM-DD</code></td></tr>
    <tr><td>Asset</td><td><code>RecordType.Name</code> → <code>RecordTypeId</code></td></tr>
    <tr><td>Saída</td><td>CSVs gravados na mesma pasta do Excel, em UTF-8 com BOM</td></tr>
  </tbody>
</table>

<h3>🛡️ Validações de campos (novo)</h3>
<p>Executadas em Contract e Asset antes da formatação de datas. Se <strong>qualquer linha</strong> da coluna for inválida, a coluna inteira é renomeada para <code>_&lt;campo&gt;</code> e deixa de ser importada, sendo o ajuste informado na mensagem de sucesso.</p>

<table>
  <thead><tr><th>Campo</th><th>Considerado inválido quando</th><th>Resultado</th></tr></thead>
  <tbody>
    <tr>
      <td><code>IRIS_DataPrimeiroPagamento__c</code></td>
      <td>Está preenchido e não é uma data válida, ou o ano é anterior a 2000</td>
      <td>Renomeado para <code>_IRIS_DataPrimeiroPagamento__c</code></td>
    </tr>
    <tr>
      <td><code>IRIS_Final_da_Placa__c</code></td>
      <td>Preenchido e diferente de apenas números, placa antiga (<code>AAA-1234</code> ou <code>AAA1234</code>) ou placa Mercosul (<code>AAA1B23</code>)</td>
      <td>Renomeado para <code>_IRIS_Final_da_Placa__c</code></td>
    </tr>
    <tr>
      <td><code>IRIS_Valor_Mensalidade__c</code></td>
      <td>Vazio, <code>NULL</code>/<code>NAN</code>/<code>NONE</code> ou zerado (aceita <code>R$</code> e formato brasileiro, como <code>1.234,56</code>)</td>
      <td>Renomeado para <code>_IRIS_Valor_Mensalidade__c</code></td>
    </tr>
  </tbody>
</table>

<h3>📅 Tratamento do ContractTerm (novo)</h3>
<ol>
  <li>Valores válidos: <code>12</code>, <code>24</code>, <code>36</code> e <code>48</code>.</li>
  <li>Linhas com valor inválido tentam receber o valor de <code>IRIS_Periodo_Total__c</code>, desde que ele seja válido.</li>
  <li>Se todas as linhas ficarem válidas, <code>ContractTerm</code> é gravado como inteiro e a quantidade de linhas copiadas é informada.</li>
  <li>Se restar alguma linha inválida, a coluna é renomeada para <code>_ContractTerm</code>.</li>
</ol>

<h3>🔧 Renomeações automáticas</h3>
<p>Aplicadas em Account, Contract e Asset. Estes campos travam a inserção, mas podem ser resolvidos por um UPDATE posterior.</p>
<table>
  <thead><tr><th>Origem</th><th>Destino</th></tr></thead>
  <tbody>
    <tr><td><code>ContractNumber</code></td><td><code>_ContractNumber</code></td></tr>
    <tr><td><code>Account.Name</code></td><td><code>_Account.Name</code></td></tr>
    <tr><td><code>IDExternoAX__c</code></td><td><code>_IDExternoAX__c</code></td></tr>
    <tr><td><code>EndDate</code></td><td><code>_EndDate</code></td></tr>
    <tr><td><code>RecordType.DeveloperName</code></td><td><code>_RecordType.DeveloperName</code></td></tr>
    <tr><td><code>IRIS_Codigo_Status_do_Tanque__c</code></td><td><code>_IRIS_Codigo_Status_do_Tanque__c</td></tr>
    <tr><td><code>IRIS_Codigo_Situacao_do_Agendamento__c</code></td><td><code>_IRIS_Codigo_Situacao_do_Agendamento__c</code></td></tr>
  </tbody>
</table>

<h3>🧹 Limpeza automática dos CSVs</h3>
<p>Os arquivos <code>Account.csv</code>, <code>Contract.csv</code> e <code>Asset.csv</code> são removidos da pasta de saída ao fechar o programa, ao trocar o produto, ao anexar um novo arquivo, ao editar o campo de Account IDs e ao resetar a interface.</p>

---

<h2>👤 Módulo Pessoa Física (produto LIVRE)</h2>

<h3>Vinculação automática</h3>
<ul>
  <li>1 Account → 1 Contract.</li>
  <li>1 Account → 1 Asset.</li>
  <li>Associação dos registros por meio do <code>AccountId</code>, aplicando os IDs informados na mesma ordem das linhas.</li>
</ul>

<h3>Exportação</h3>
<p>Botões <strong>Account</strong>, <strong>Contract</strong> e <strong>Asset</strong>, cada um copiando o respectivo CSV para a Área de Transferência.</p>

<h3>Regras por objeto</h3>
<table>
  <thead>
    <tr><th>Objeto</th><th>Campo</th><th>Regra</th></tr>
  </thead>
  <tbody>
    <tr><td rowspan="6"><strong>Account</strong></td><td><code>Id</code></td><td>Recebe os Account IDs informados. A quantidade deve corresponder aos registros da aba.</td></tr>
    <tr><td><code>Email</code> → <code>Email__c</code></td><td>Renomeação de campo</td></tr>
    <tr><td><code>CPF__pc</code></td><td>Remove caracteres não numéricos, garante 11 dígitos e preserva zeros à esquerda</td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>0125A0000013RxeQAE</code></td></tr>
    <tr><td><code>AreaNegocio__c</code></td><td><code>Leves</code></td></tr>
    <tr><td>Operação</td><td>UPDATE opcional</td></tr>
    <tr><td rowspan="9"><strong>Contract</strong></td><td><code>AccountId</code></td><td>Recebe os IDs informados, mantendo a relação 1:1 (quantidade validada)</td></tr>
    <tr><td><code>Status</code></td><td><code>Draft</code></td></tr>
    <tr><td><code>IRIS_Categoria_Contrato__c</code></td><td><code>2</code></td></tr>
    <tr><td><code>ContractTerm</code></td><td>Validado (12/24/36/48) conforme regra comum</td></tr>
    <tr><td>Datas</td><td>Convertidas para <code>YYYY-MM-DD</code></td></tr>
    <tr><td><code>IRIS_CapturaReservaPrimeiraParcela__c</code> / <code>IRIS_ReservaPrimeiraParcela__c</code></td><td><code>TRUE</code></td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>012U6000000OTnFIAW</code></td></tr>
    <tr><td>Validações de campos</td><td>Primeiro pagamento, final da placa e mensalidade</td></tr>
    <tr><td>Operação</td><td>INSERT</td></tr>
    <tr><td rowspan="6"><strong>Asset</strong></td><td><code>AccountId</code></td><td>Recebe os IDs informados, mantendo a relação 1:1 (quantidade validada)</td></tr>
    <tr><td>Datas</td><td>Convertidas para <code>YYYY-MM-DD</code></td></tr>
    <tr><td><code>RecordType.Name</code> → <code>RecordTypeId</code></td><td>Renomeação</td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>012HY0000004NyFYAU</code> (aplicado quando a coluna existe)</td></tr>
    <tr><td>Validações de campos</td><td>Primeiro pagamento, final da placa e mensalidade</td></tr>
    <tr><td>Operação</td><td>UPSERT via <code>Placa__c</code></td></tr>
  </tbody>
</table>

---

<h2>🏢 Módulo Pessoa Jurídica (produto FLEET)</h2>

<h3>Vinculação automática</h3>
<ul>
  <li>1 Account → N Contracts.</li>
  <li>1 Account → N Assets.</li>
  <li>Com <strong>1 Account ID</strong>, todos os Contracts e Assets recebem esse ID.</li>
  <li>Com <strong>mais de 1 Account ID</strong>, as contas são identificadas pelo <code>Account.Name</code> da aba <code>Contract</code>, na ordem em que aparecem, e cada conta recebe o ID correspondente.</li>
  <li>Validação de consistência entre Contract e Asset.</li>
</ul>

<h3>🔗 Vínculo Account × Contract (novo)</h3>
<p>Para planilhas com mais de uma conta, o programa interrompe o processamento nos seguintes casos:</p>
<ul>
  <li>A quantidade de contas distintas em <code>Account.Name</code> (aba Contract) é diferente da quantidade de Account IDs informados.</li>
  <li>A ordem das contas da aba <code>Account</code> (coluna <code>Name</code>) é diferente da ordem da aba <code>Contract</code>. Nesse caso o erro lista até 8 divergências, no formato <code>Posição N: Account = '...' | Contract = '...'</code>.</li>
</ul>
<p>A comparação ignora diferenças entre maiúsculas e minúsculas. Se a aba <code>Contract</code> não tiver <code>Account.Name</code>, os IDs são distribuídos em ciclo, como na versão anterior.</p>

<h3>Exportação</h3>
<p>Botões <strong>Contract</strong> e <strong>Asset</strong>. O <code>Account.csv</code> continua sendo gerado na pasta de saída, mas não possui botão na interface.</p>

<h3>Regras por objeto</h3>
<table>
  <thead>
    <tr><th>Objeto</th><th>Campo</th><th>Regra</th></tr>
  </thead>
  <tbody>
    <tr><td rowspan="5"><strong>Account</strong></td><td><code>Id</code></td><td>Recebe os Account IDs informados</td></tr>
    <tr><td><code>Email</code> → <code>Email__c</code></td><td>Renomeação de campo</td></tr>
    <tr><td><code>CPF__pc</code></td><td>Remove espaços e adiciona <code>0</code> à esquerda quando o valor tem 13 caracteres</td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>0125A0000013RibQAE</code></td></tr>
    <tr><td><code>AreaNegocio__c</code></td><td><code>Leves</code></td></tr>
    <tr><td rowspan="9"><strong>Contract</strong></td><td><code>AccountId</code></td><td>Atribuído por conta, agrupando pelo <code>Account.Name</code></td></tr>
    <tr><td><code>Status</code></td><td><code>Draft</code></td></tr>
    <tr><td><code>IRIS_Categoria_Contrato__c</code></td><td><code>2</code></td></tr>
    <tr><td><code>ContractTerm</code></td><td>Validado (12/24/36/48) conforme regra comum</td></tr>
    <tr><td>Datas</td><td>Convertidas para <code>YYYY-MM-DD</code></td></tr>
    <tr><td><code>IRIS_CapturaReservaPrimeiraParcela__c</code> / <code>IRIS_ReservaPrimeiraParcela__c</code></td><td><code>false</code></td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>012U6000009ru5eIAA</code></td></tr>
    <tr><td>Validações de campos</td><td>Primeiro pagamento, final da placa e mensalidade</td></tr>
    <tr><td>Operação</td><td>INSERT</td></tr>
    <tr><td rowspan="6"><strong>Asset</strong></td><td><code>AccountId</code></td><td>Segue o <code>AccountId</code> do Contract ao qual o Asset pertence</td></tr>
    <tr><td>Datas</td><td>Convertidas para <code>YYYY-MM-DD</code></td></tr>
    <tr><td><code>RecordType.Name</code> → <code>RecordTypeId</code></td><td>Renomeação</td></tr>
    <tr><td><code>RecordTypeId</code></td><td><code>012U6000009ru5JIAQ</code> (sempre aplicado)</td></tr>
    <tr><td>Validações de campos</td><td>Primeiro pagamento, final da placa e mensalidade</td></tr>
    <tr><td>Operação</td><td>UPSERT via <code>Placa__c</code></td></tr>
  </tbody>
</table>

<h3>🔍 Validação Contract × Asset</h3>
<p>Compara <code>IRIS_Contrato__r.IRIS_CodigoContratoMasterLocavia__c</code> (Asset) com <code>IRIS_CodigoContratoMasterLocavia__c</code> (Contract). Se um Asset referenciar um contrato inexistente, o processamento é interrompido e os códigos faltantes são listados. Quando os dois campos existem e a validação passa, o <code>AccountId</code> de cada Asset é definido a partir do Contract correspondente.</p>

<h3>ℹ️ Status do Contract</h3>
<p>O programa grava <code>Status = Draft</code> no CSV do Contract, pois é necessário informar um valor de Status para que o novo registro seja gravado. A conversão de <code>Draft</code> para <code>Activated</code> acontece dentro do Salesforce, na inserção, e não é realizada pelo programa.</p>

---

<h2>🔎 SOQL por CPF / CNPJ</h2>

<p>O botão fica visível apenas quando há <strong>produto selecionado</strong>, <strong>arquivo anexado</strong> e o <strong>campo de Account IDs vazio</strong>. Seu rótulo muda conforme o produto: <strong>Gerar SOQL por CPF</strong> (LIVRE) ou <strong>Gerar SOQL por CNPJ</strong> (FLEET).</p>

<p>O programa localiza a primeira aba cujo nome contenha <code>Account</code> ou <code>Clientes</code>, utiliza a coluna <code>CPF__pc</code>, remove caracteres não numéricos, padroniza os valores para 11 dígitos, elimina duplicidades e copia a consulta gerada para a Área de Transferência, informando a quantidade de documentos encontrados.</p>

<pre><code>SELECT Id, Name, CPF__pc
FROM Account
WHERE CPF__pc IN (...)
ORDER BY Name</code></pre>

<blockquote>
  <strong>Atenção:</strong> apesar do rótulo <strong>CNPJ</strong> no produto FLEET, o campo utilizado no código atual é <code>CPF__pc</code>, com padronização para 11 dígitos. Isso não corresponde ao formato convencional de um CNPJ.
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
