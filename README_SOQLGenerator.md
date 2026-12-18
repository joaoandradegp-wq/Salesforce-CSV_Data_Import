<p><a href="README.md">⬅️ Voltar ao README principal</a></p>

<h1>🔎 SOQL Generator</h1>

<p>Ferramenta desktop independente para gerar consultas SOQL a partir de múltiplos IDs ou valores, permitindo selecionar o objeto Salesforce, configurar o campo de filtro e dividir automaticamente as consultas em partes.</p>

<h2>🚀 Como usar</h2>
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

<h2>⚙️ Objetos disponíveis</h2>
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

<h2>🔧 Recursos</h2>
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

<h2>📝 Exemplo de consulta - Contract</h2>
<pre><code>SELECT id, IRIS_CodigoContratoLocavia__c, Status
FROM Contract
WHERE IRIS_CodigoContratoLocavia__c IN ('valor1','valor2','valor3')
ORDER BY CreatedDate DESC</code></pre>

<h2>📝 Exemplo de consulta - Asset</h2>
<pre><code>SELECT id, IRIS_NomedoAtivo__c, Placa__c
FROM Asset
WHERE Placa__c IN ('ABC1234','DEF5678')
ORDER BY CreatedDate DESC</code></pre>
