-- liquibase formatted sql
-- changeset HALO:1764328985083 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_intl_ord.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_intl_ord.sql:null:7a6052b2e302e0391b611afa7c7ad7aea90bee1c:create

create or replace editionable synonym halo.meddra_intl_ord for halodb.vw_meddra_intl_ord;

