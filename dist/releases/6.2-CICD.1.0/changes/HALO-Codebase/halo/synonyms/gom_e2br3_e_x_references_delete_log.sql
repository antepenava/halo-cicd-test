-- liquibase formatted sql
-- changeset HALO:1764328968608 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_e_x_references_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_e_x_references_delete_log.sql:null:de776211f8133d81aef59e44b1adb623ac41e540:create

create or replace editionable synonym halo.gom_e2br3_e_x_references_delete_log for halodb.vw_gom_e2br3_e_x_references_delete_log;

