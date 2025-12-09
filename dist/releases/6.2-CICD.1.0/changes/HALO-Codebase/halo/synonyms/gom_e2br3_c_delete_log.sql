-- liquibase formatted sql
-- changeset HALO:1764328967040 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_e2br3_c_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_e2br3_c_delete_log.sql:null:a8fa75be11c0aebc6daed26211ff36079931162b:create

create or replace editionable synonym halo.gom_e2br3_c_delete_log for halodb.vw_gom_e2br3_c_delete_log;

