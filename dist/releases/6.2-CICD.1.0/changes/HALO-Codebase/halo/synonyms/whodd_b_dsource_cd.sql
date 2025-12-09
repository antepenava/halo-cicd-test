-- liquibase formatted sql
-- changeset HALO:1764329003257 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_dsource_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_dsource_cd.sql:null:114081a677439e78fb71544fe09a9dae9608bebe:create

create or replace editionable synonym halo.whodd_b_dsource_cd for halodb.vw_whodd_b_dsource_cd;

