-- liquibase formatted sql
-- changeset HALO:1764328977499 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_temp_lob_storage.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_temp_lob_storage.sql:null:dfdd3841ff01115931a451a9a14f1a3a90711889:create

create or replace editionable synonym halo.gom_temp_lob_storage for halodb.vw_gom_temp_lob_storage;

