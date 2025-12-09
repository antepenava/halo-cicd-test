-- liquibase formatted sql
-- changeset HALO:1764328981219 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\halodb_db_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/halodb_db_log.sql:null:72798d46d51a06ab8c04b0f1bd11abd85be8e066:create

create or replace editionable synonym halo.halodb_db_log for halodb.vw_halodb_db_log;

