-- liquibase formatted sql
-- changeset HALO:1764329005104 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_med_prod_replacement.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_med_prod_replacement.sql:null:789d0c40d18b4446040caad42e4909c1fab388ae:create

create or replace editionable synonym halo.whodd_c_med_prod_replacement for halodb.vw_whodd_c_med_prod_replacement;

