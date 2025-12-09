-- liquibase formatted sql
-- changeset HALO:1764329006941 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit_x_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit_x_cd.sql:null:aeb414327e662e24a5f16c61e7bba908602731cf:create

create or replace editionable synonym halo.whodd_c_unit_x_cd for halodb.vw_whodd_c_unit_x_cd;

