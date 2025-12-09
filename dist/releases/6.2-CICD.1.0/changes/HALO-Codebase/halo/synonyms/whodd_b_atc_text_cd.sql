-- liquibase formatted sql
-- changeset HALO:1764329002869 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_atc_text_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_atc_text_cd.sql:null:03c06140db1c2f73100002cf5820478e1e458e11:create

create or replace editionable synonym halo.whodd_b_atc_text_cd for halodb.vw_whodd_b_atc_text_cd;

