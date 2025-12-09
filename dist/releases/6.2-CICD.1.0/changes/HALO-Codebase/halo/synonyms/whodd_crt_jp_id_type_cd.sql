-- liquibase formatted sql
-- changeset HALO:1764329008092 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_id_type_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_id_type_cd.sql:null:8967f1a287948a6debd98783a690c5b7e1c10c52:create

create or replace editionable synonym halo.whodd_crt_jp_id_type_cd for halodb.vw_whodd_crt_jp_id_type_cd;

