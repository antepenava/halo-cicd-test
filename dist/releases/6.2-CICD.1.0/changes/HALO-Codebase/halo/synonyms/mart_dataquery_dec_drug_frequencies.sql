-- liquibase formatted sql
-- changeset HALO:1764328983615 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_dataquery_dec_drug_frequencies.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_dataquery_dec_drug_frequencies.sql:null:572c2e7d27faae1b3319fc4640782b0065b31e91:create

create or replace editionable synonym halo.mart_dataquery_dec_drug_frequencies for halodb.vw_mart_dataquery_dec_drug_frequencies;

