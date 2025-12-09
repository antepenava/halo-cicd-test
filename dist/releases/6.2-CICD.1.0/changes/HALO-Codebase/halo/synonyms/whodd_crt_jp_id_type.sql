-- liquibase formatted sql
-- changeset HALO:1764329007994 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_id_type.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_id_type.sql:null:8ea3c2939c84e161f0fb07965bfbfce25361c97f:create

create or replace editionable synonym halo.whodd_crt_jp_id_type for halodb.vw_whodd_crt_jp_id_type;

