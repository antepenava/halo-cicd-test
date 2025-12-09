-- liquibase formatted sql
-- changeset HALO:1764328972180 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_metadata_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_metadata_delete_log.sql:null:ef015a3e8d2bf7942b7842a5b6f4aedc745a11aa:create

create or replace editionable synonym halo.gom_lv_metadata_delete_log for halodb.vw_gom_lv_metadata_delete_log;

