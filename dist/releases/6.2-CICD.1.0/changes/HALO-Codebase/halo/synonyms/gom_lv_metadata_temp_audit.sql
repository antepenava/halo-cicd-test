-- liquibase formatted sql
-- changeset HALO:1764328972322 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_metadata_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_metadata_temp_audit.sql:null:5c4372df8dfdd2b5fdf993f9a66d55deb2ed00ed:create

create or replace editionable synonym halo.gom_lv_metadata_temp_audit for halodb.vw_gom_lv_metadata_temp_audit;

