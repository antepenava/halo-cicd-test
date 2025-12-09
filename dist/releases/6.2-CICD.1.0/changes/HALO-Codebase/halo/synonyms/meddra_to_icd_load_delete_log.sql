-- liquibase formatted sql
-- changeset HALO:1764328987665 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_to_icd_load_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_to_icd_load_delete_log.sql:null:d73aec707b35d033cf4c9852313ad4b26508e7af:create

create or replace editionable synonym halo.meddra_to_icd_load_delete_log for halodb.vw_meddra_to_icd_load_delete_log;

