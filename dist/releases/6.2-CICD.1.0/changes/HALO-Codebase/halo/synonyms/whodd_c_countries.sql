-- liquibase formatted sql
-- changeset HALO:1764329004319 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_countries.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_countries.sql:null:f9dd820677cac3326b645ca2c4584de80a7906d1:create

create or replace editionable synonym halo.whodd_c_countries for halodb.vw_whodd_c_countries;

