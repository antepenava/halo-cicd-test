-- liquibase formatted sql
-- changeset HALODB:1764329150642 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_lastchanged.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_lastchanged.sql:null:ba4d4cba5fc571094ccff3ed854ef0b9f5110cd2:create

create index halodb.idx_gpm_master_lastchanged on
    halodb.gom_process_master (
        master_lastchanged
    );

