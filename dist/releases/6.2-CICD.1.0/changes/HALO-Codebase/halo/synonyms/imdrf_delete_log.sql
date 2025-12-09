-- liquibase formatted sql
-- changeset HALO:1764328982556 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\imdrf_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/imdrf_delete_log.sql:null:797bf3fe3a3343811688093fb6020d8ed1f47ec9:create

create or replace editionable synonym halo.imdrf_delete_log for halodb.vw_imdrf_delete_log;

