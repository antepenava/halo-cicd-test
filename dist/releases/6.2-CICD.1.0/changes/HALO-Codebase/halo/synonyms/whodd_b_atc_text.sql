-- liquibase formatted sql
-- changeset HALO:1764329002809 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_atc_text.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_atc_text.sql:null:3b53057532f64bd8ffed02350f2f96a499613162:create

create or replace editionable synonym halo.whodd_b_atc_text for halodb.vw_whodd_b_atc_text;

