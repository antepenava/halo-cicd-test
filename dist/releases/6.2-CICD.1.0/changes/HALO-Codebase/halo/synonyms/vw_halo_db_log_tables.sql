-- liquibase formatted sql
-- changeset HALO:1764329002554 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\vw_halo_db_log_tables.sql
-- sqlcl_snapshot src/database/halo/synonyms/vw_halo_db_log_tables.sql:null:d3cfc00b62d7905381bdfcd0be0ff2a3d4983975:create

create or replace editionable synonym halo.vw_halo_db_log_tables for halodb.vw_halo_db_log_tables;

