-- liquibase formatted sql
-- changeset HALO:1764329005039 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_med_prod_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_med_prod_cd.sql:null:74beab02b6a0db091ba7426c858e4e25bae803b2:create

create or replace editionable synonym halo.whodd_c_med_prod_cd for halodb.vw_whodd_c_med_prod_cd;

