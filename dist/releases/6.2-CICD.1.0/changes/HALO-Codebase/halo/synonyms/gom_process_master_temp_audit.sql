-- liquibase formatted sql
-- changeset HALO:1764328974779 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_temp_audit.sql:null:e7d69e6d318340af10a5caae703a643f489d77ab:create

create or replace editionable synonym halo.gom_process_master_temp_audit for halodb.vw_gom_process_master_temp_audit;

