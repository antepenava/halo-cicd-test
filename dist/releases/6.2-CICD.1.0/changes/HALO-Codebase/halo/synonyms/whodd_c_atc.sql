-- liquibase formatted sql
-- changeset HALO:1764329004161 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_atc.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_atc.sql:null:c62c1e264b19a84cf04fe47845aa5e30bc0d6451:create

create or replace editionable synonym halo.whodd_c_atc for halodb.vw_whodd_c_atc;

