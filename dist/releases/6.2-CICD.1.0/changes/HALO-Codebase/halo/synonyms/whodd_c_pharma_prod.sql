-- liquibase formatted sql
-- changeset HALO:1764329005445 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_pharma_prod.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_pharma_prod.sql:null:f8e740a0b6a0bd871ff4d330c4321046b0a39342:create

create or replace editionable synonym halo.whodd_c_pharma_prod for halodb.vw_whodd_c_pharma_prod;

