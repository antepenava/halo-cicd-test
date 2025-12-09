-- liquibase formatted sql
-- changeset HALO:1764328982272 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idf_drug_en.sql
-- sqlcl_snapshot src/database/halo/synonyms/idf_drug_en.sql:null:5917f16c20b528474397d4dd5b74ca0698909544:create

create or replace editionable synonym halo.idf_drug_en for halodb.vw_idf_drug_en;

