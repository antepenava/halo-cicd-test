-- liquibase formatted sql
-- changeset HALO:1764329007253 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_crt_jp_atc_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_crt_jp_atc_cd.sql:null:94f22f9439824a22d6567a9bd8dc6acb3e41aeb0:create

create or replace editionable synonym halo.whodd_crt_jp_atc_cd for halodb.vw_whodd_crt_jp_atc_cd;

