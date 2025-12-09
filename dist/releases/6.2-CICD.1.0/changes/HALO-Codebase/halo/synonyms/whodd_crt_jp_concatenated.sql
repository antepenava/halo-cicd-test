-- liquibase formatted sql
-- changeset HALO:1764329007426 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_concatenated.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_concatenated.sql:null:838b1d8c54494356ddbfc41e1fbba8dfa6853a40:create

create or replace editionable synonym halo.whodd_crt_jp_concatenated for halodb.vw_whodd_crt_jp_concatenated;

