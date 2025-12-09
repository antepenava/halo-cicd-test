-- liquibase formatted sql
-- changeset HALO:1764328984613 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_hlgt_hlt_comp_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_hlgt_hlt_comp_delete_log.sql:null:1afe151dd7b45f2724aaa89d0645ca5a70cf526c:create

create or replace editionable synonym halo.meddra_hlgt_hlt_comp_delete_log for halodb.vw_meddra_hlgt_hlt_comp_delete_log;

