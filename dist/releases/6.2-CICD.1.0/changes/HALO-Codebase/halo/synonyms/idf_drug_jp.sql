-- liquibase formatted sql
-- changeset HALO:1764328982338 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idf_drug_jp.sql
-- sqlcl_snapshot src/database/halo/synonyms/idf_drug_jp.sql:null:77d570b0d88688e31eaf1c2b74fd8be2da3acb26:create

create or replace editionable synonym halo.idf_drug_jp for halodb.vw_idf_drug_jp;

