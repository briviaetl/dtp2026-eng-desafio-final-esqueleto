-- usamos a config "alias" aqui para evitar que a tabela
-- dentro do BigQuery fique com o préfixo silver_
{{ config(alias="exemplo") }}


-- usamos o "source" pois os dados que queremos consultar
-- estão configurados como dados de origem, dentro do arquivo bronze/sources.yml
-- geralmente o source é usado para dados que estão "fora" do projeto dbt atual, podendo
-- estar em um outro banco de dados ou algo do tipo
select item_description
from {{ source("iwoa_liquor", "sales") }}
