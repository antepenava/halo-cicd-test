-- liquibase formatted sql
-- changeset HALO:1764329005380 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_pharm_form_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_pharm_form_cd.sql:null:7111f0a41bd60279f406e5e6b10363367baa8ef8:create

create or replace editionable synonym halo.whodd_c_pharm_form_cd for halodb.vw_whodd_c_pharm_form_cd;

