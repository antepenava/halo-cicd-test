-- liquibase formatted sql
-- changeset HALO:1764329006075 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_strength.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_strength.sql:null:446c0cae1667b326cc85363ed704102374806fd9:create

create or replace editionable synonym halo.whodd_c_strength for halodb.vw_whodd_c_strength;

