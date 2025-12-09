-- liquibase formatted sql
-- changeset HALO:1764329004017 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_substances_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_substances_cd.sql:null:6025545b2a2dfd52749b421de1ea5d2fb998825d:create

create or replace editionable synonym halo.whodd_b_substances_cd for halodb.vw_whodd_b_substances_cd;

