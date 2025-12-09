-- liquibase formatted sql
-- changeset HALO:1764328999287 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mv_whodd_crt_jp_generic_names.sql
-- sqlcl_snapshot src/database/halo/synonyms/mv_whodd_crt_jp_generic_names.sql:null:a336f8d1c91c5571e2f99e61355a837f31393ce3:create

create or replace editionable synonym halo.mv_whodd_crt_jp_generic_names for halodb.mv_whodd_crt_jp_generic_names;

