-- liquibase formatted sql
-- changeset HALO:1764328984254 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_full_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_full_delete_log.sql:null:a3f3fdd3c106545eac5b8015e45924bcac73e9b1:create

create or replace editionable synonym halo.meddra_full_delete_log for halodb.vw_meddra_full_delete_log;

