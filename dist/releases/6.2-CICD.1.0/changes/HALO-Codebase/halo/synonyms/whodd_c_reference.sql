-- liquibase formatted sql
-- changeset HALO:1764329005854 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_reference.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_reference.sql:null:f87d73d0d882687268983b9d1d9ff8ff2189cda6:create

create or replace editionable synonym halo.whodd_c_reference for halodb.vw_whodd_c_reference;

