-- liquibase formatted sql
-- changeset HALODB:1764329151022 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_reason.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_reason.sql:null:2aaeb50f174a6108ffbc2ac65ff0020b7379a650:create

create index halodb.idx_gpm_reason on
    halodb.gom_process_master_linked_records (
        reason
    );

