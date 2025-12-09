-- liquibase formatted sql
-- changeset HALO:1764328972605 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_master_metadata.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_master_metadata.sql:null:87a2d78ebf5dc759bf2104b2ffeab22f9a33748d:create

create or replace editionable synonym halo.gom_master_metadata for halodb.vw_gom_master_metadata;

