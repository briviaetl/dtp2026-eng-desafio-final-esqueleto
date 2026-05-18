-- usamos a config "alias" aqui para evitar que a tabela
-- dentro do BigQuery fique com o préfixo gold_
{{ config(alias="exemplo") }}

-- usamos o "ref" pois os dados que queremos consultar
-- são de um modelo dbt presente neste mesmo projeto
-- importante: cada modelo/arquivo dbt deve ter um nome único
-- por isso usamos o préfixo silver/gold para evitar erros do dbt quanto a isto
select item_description
from {{ ref("silver_exemplo") }}
