-- liquibase formatted sql
-- changeset HALO:1764328986904 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_smq_list_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_smq_list_delete_log.sql:null:d04b46d27889c8cd501089594e4f7179b0359187:create

create or replace editionable synonym halo.meddra_smq_list_delete_log for halodb.vw_meddra_smq_list_delete_log;

