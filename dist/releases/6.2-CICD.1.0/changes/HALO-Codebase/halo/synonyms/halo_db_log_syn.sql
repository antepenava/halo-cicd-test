-- liquibase formatted sql
-- changeset HALO:1764328981151 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\halo_db_log_syn.sql
-- sqlcl_snapshot src/database/halo/synonyms/halo_db_log_syn.sql:null:202938d0f21bd53649cc3d8163a8fb554a7a7da8:create

create or replace editionable synonym halo.halo_db_log_syn for halodb.vw_halo_db_log;

