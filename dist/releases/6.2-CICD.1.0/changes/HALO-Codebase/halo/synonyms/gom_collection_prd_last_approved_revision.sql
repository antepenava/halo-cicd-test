-- liquibase formatted sql
-- changeset HALO:1764328963094 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_collection_prd_last_approved_revision.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_collection_prd_last_approved_revision.sql:null:38bad1a96005a02f7f0b84224ae41966d76c2202:create

create or replace editionable synonym halo.gom_collection_prd_last_approved_revision for halodb.vw_gom_collection_prd_last_approved_revision
;

