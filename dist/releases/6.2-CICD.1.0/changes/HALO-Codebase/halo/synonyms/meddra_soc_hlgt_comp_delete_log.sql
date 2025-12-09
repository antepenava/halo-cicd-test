-- liquibase formatted sql
-- changeset HALO:1764328987312 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_soc_hlgt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_soc_hlgt_comp_delete_log.sql:null:99bb3665929596dda4fe0d8476712a6e4a964a12:create

create or replace editionable synonym halo.meddra_soc_hlgt_comp_delete_log for halodb.vw_meddra_soc_hlgt_comp_delete_log;

