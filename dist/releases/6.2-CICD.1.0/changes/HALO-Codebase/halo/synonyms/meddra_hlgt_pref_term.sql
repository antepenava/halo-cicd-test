-- liquibase formatted sql
-- changeset HALO:1764328984675 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlgt_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlgt_pref_term.sql:null:9a611acd237646bf2c4598c285d666b9d0d0c123:create

create or replace editionable synonym halo.meddra_hlgt_pref_term for halodb.vw_meddra_hlgt_pref_term;

