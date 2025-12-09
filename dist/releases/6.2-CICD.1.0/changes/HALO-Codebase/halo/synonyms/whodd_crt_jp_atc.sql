-- liquibase formatted sql
-- changeset HALO:1764329007129 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_atc.sql:null:ad467f70faddedb2bd8ce28d922b71b78b8ae064:create

create or replace editionable synonym halo.whodd_crt_jp_atc for halodb.vw_whodd_crt_jp_atc;

