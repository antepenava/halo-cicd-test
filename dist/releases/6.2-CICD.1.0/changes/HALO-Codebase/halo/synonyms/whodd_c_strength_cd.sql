-- liquibase formatted sql
-- changeset HALO:1764329006141 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_strength_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_strength_cd.sql:null:b46bb5c7932998135d790ec5c4104a70f86bfa87:create

create or replace editionable synonym halo.whodd_c_strength_cd for halodb.vw_whodd_c_strength_cd;

