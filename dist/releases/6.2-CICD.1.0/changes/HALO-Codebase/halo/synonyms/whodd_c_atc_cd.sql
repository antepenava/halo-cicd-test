-- liquibase formatted sql
-- changeset HALO:1764329004239 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_atc_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_atc_cd.sql:null:a1b9e8b9a125254310cfa62b60dd015182326b30:create

create or replace editionable synonym halo.whodd_c_atc_cd for halodb.vw_whodd_c_atc_cd;

