-- liquibase formatted sql
-- changeset HALO:1764328999344 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mv_whodd_crt_jp_id_mapping.sql
-- sqlcl_snapshot src/database/halo/synonyms/mv_whodd_crt_jp_id_mapping.sql:null:a8184e2c1f5ab4e81c3b3cb2b3b09f757d988c9a:create

create or replace editionable synonym halo.mv_whodd_crt_jp_id_mapping for halodb.mv_whodd_crt_jp_id_mapping;

