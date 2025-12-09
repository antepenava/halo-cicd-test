-- liquibase formatted sql
-- changeset HALO:1764328961791 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_activity_reg_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_activity_reg_delete_log.sql:null:d4e5e3a6f654bbf7b0f71698006fb9b6c83e6ed2:create

create or replace editionable synonym halo.gom_activity_reg_delete_log for halodb.vw_gom_activity_reg_delete_log;

