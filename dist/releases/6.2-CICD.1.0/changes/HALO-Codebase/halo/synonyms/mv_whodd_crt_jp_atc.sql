-- liquibase formatted sql
-- changeset HALO:1764328999233 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mv_whodd_crt_jp_atc.sql
-- sqlcl_snapshot src/database/halo/synonyms/mv_whodd_crt_jp_atc.sql:null:ed3eeccf5f2cc879496859503f53cd6d383518c0:create

create or replace editionable synonym halo.mv_whodd_crt_jp_atc for halodb.mv_whodd_crt_jp_atc;

