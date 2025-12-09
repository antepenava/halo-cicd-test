-- liquibase formatted sql
-- changeset HALO:1764328968419 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_e_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_e_delete_log.sql:null:5452bfe8b65345a00da415a0c3451a517a2735bb:create

create or replace editionable synonym halo.gom_e2br3_e_delete_log for halodb.vw_gom_e2br3_e_delete_log;

