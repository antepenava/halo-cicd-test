-- liquibase formatted sql
-- changeset HALO:1764328999428 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mv_whodd_crt_jp_id_type.sql
-- sqlcl_snapshot src/database/halo/synonyms/mv_whodd_crt_jp_id_type.sql:null:675a79b6a56d8e2d2a21b1ebb8d14135ccf08b77:create

create or replace editionable synonym halo.mv_whodd_crt_jp_id_type for halodb.mv_whodd_crt_jp_id_type;

