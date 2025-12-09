-- liquibase formatted sql
-- changeset HALO:1764328982209 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idf_drug_combined.sql
-- sqlcl_snapshot src/database/halo/synonyms/idf_drug_combined.sql:null:2ee0e395a40d664a129a7223f2ed9bee3a14c2c3:create

create or replace editionable synonym halo.idf_drug_combined for halodb.vw_idf_drug_combined;

