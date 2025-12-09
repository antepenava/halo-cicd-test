-- liquibase formatted sql
-- changeset HALO:1764329006645 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_unit_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_unit_cd.sql:null:7e445aa7c0293a86bdae4a2db15aae0ec6951417:create

create or replace editionable synonym halo.whodd_c_unit_cd for halodb.vw_whodd_c_unit_cd;

