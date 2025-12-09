-- liquibase formatted sql
-- changeset HALO:1764328974310 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_child_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_child_temp_audit.sql:null:b79a033d619b5b5bb61add794a6009303d8362e9:create

create or replace editionable synonym halo.gom_process_child_temp_audit for halodb.vw_gom_process_child_temp_audit;

