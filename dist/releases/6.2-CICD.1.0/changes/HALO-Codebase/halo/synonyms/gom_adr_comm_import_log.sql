-- liquibase formatted sql
-- changeset HALO:1764328961863 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_adr_comm_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_adr_comm_import_log.sql:null:02924b6e13c754af21d0cbaca578b959ee5986f7:create

create or replace editionable synonym halo.gom_adr_comm_import_log for halodb.vw_gom_adr_comm_import_log;

