-- liquibase formatted sql
-- changeset HALO:1764329008197 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_version.sql:null:d3bb2cfb250e125476a1f3849dca88e8f4412778:create

create or replace editionable synonym halo.whodd_crt_jp_version for halodb.vw_whodd_crt_jp_version;

