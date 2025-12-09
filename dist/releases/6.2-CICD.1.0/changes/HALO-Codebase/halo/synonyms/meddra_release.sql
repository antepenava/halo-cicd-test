-- liquibase formatted sql
-- changeset HALO:1764328985656 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_release.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_release.sql:null:4dbc71f209bd7abbb367daaab9498250040ef7fd:create

create or replace editionable synonym halo.meddra_release for halodb.vw_meddra_release;

