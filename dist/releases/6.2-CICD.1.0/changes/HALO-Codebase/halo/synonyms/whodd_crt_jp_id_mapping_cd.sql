-- liquibase formatted sql
-- changeset HALO:1764329007835 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_id_mapping_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_id_mapping_cd.sql:null:b69d89b7feb1e2cfbf1fd55b6ff670294dd1a977:create

create or replace editionable synonym halo.whodd_crt_jp_id_mapping_cd for halodb.vw_whodd_crt_jp_id_mapping_cd;

