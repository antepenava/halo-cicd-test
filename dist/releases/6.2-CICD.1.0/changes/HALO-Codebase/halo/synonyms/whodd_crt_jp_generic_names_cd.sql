-- liquibase formatted sql
-- changeset HALO:1764329007670 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_generic_names_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_generic_names_cd.sql:null:ce6613f36f399c2febe1d30efe25f1478202e2cc:create

create or replace editionable synonym halo.whodd_crt_jp_generic_names_cd for halodb.vw_whodd_crt_jp_generic_names_cd;

