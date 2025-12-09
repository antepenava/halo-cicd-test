-- liquibase formatted sql
-- changeset HALO:1764328985724 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_release_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_release_delete_log.sql:null:a6dd3e773d217d0e5fdc1392b73da7c6b2551b16:create

create or replace editionable synonym halo.meddra_release_delete_log for halodb.vw_meddra_release_delete_log;

