-- liquibase formatted sql
-- changeset HALO:1764329002933 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_countries.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_countries.sql:null:1947e468aca5eb683d4fb65b87c11ae48e940c0e:create

create or replace editionable synonym halo.whodd_b_countries for halodb.vw_whodd_b_countries;

