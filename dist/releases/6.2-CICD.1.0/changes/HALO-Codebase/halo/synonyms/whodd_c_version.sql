-- liquibase formatted sql
-- changeset HALO:1764329007032 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_version.sql:null:7b48e45eb81c206c51c7ee9f6a1c8d5028f8fe4c:create

create or replace editionable synonym halo.whodd_c_version for halodb.vw_whodd_c_version;

