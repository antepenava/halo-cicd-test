-- liquibase formatted sql
-- changeset HALO:1764329006719 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit_l.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit_l.sql:null:61f0a5d6552853fc67c4eb4042d8a146072d478b:create

create or replace editionable synonym halo.whodd_c_unit_l for halodb.vw_whodd_c_unit_l;

