-- liquibase formatted sql
-- changeset HALO:1764328962658 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_blobs.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_blobs.sql:null:56ee33e8b99ff781663439d5a190f99272249a5a:create

create or replace editionable synonym halo.gom_blobs for halodb.vw_gom_blobs;

