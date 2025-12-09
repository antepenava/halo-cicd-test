-- liquibase formatted sql
-- changeset HALO:1764328970159 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_icsr_json_import_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_icsr_json_import_log.sql:null:5569a70bdc17aa2c117e26b0a85e382deba300bb:create

create or replace editionable synonym halo.gom_e2br3_icsr_json_import_log for halodb.vw_gom_e2br3_icsr_json_import_log;

