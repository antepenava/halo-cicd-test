-- liquibase formatted sql
-- changeset HALO:1764329006864 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit_x.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit_x.sql:null:652661dde47b626ef3f1691e3a87298610384a75:create

create or replace editionable synonym halo.whodd_c_unit_x for halodb.vw_whodd_c_unit_x;

