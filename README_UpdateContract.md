<p><a href="README.md">⬅️ Voltar ao README principal</a></p>

<h1>🔄 Update Contract Database</h1>

<p>Ferramenta independente para preparação de dados do objeto Contract, com tratamento de planilhas, conversão de campos, comparação de execuções anteriores e geração de arquivo para atualização no Salesforce.</p>

<h2>🚀 Como usar</h2>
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

<h2>🔧 De/Para de campos</h2>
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

<h2>🔄 Mapeamento de Status</h2>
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

<h2>📊 Comparação com execução anterior</h2>
<p>Quando existe uma execução anterior, os registros são comparados pelo campo <code>id</code>, considerando <code>StartDate</code>, <code>Status</code> e <code>IRIS_DataCancelamento__c</code>.</p>

<p>São apresentados:</p>
<ul>
  <li>Total de registros.</li>
  <li>Novos registros.</li>
  <li>Registros atualizados.</li>
</ul>

<h2>📝 Log de execução</h2>
<p>As informações são registradas em <code>log_atualizacoes.txt</code>, incluindo data da execução, total de registros, novos registros e registros atualizados.</p>

<h2>📁 Arquivo de saída</h2>
<p>O arquivo tratado é salvo no formato <code>DD-MM-AAAA.xlsx</code>.</p>
