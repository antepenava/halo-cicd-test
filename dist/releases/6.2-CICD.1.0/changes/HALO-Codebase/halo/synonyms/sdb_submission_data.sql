-- liquibase formatted sql
-- changeset HALO:1764329000536 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\sdb_submission_data.sql
-- sqlcl_snapshot src/database/halo/synonyms/sdb_submission_data.sql:null:29b8db1e36a30323020badf236cc78aff1c14834:create

create or replace editionable synonym halo.sdb_submission_data for halodb.vw_sdb_submission_data;

