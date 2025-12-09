-- liquibase formatted sql
-- changeset HALO:1764328982396 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\idf_formulation.sql
-- sqlcl_snapshot src/database/halo/synonyms/idf_formulation.sql:null:1cc94e9853275f5469dcc11e9166c4e50a9362ce:create

create or replace editionable synonym halo.idf_formulation for halodb.vw_idf_formulation;

