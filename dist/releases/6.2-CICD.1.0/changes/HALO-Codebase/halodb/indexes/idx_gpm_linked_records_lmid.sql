-- liquibase formatted sql
-- changeset HALODB:1764329150137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_linked_records_lmid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_linked_records_lmid.sql:null:69fcd2b1bf863b2d30fac245c535ca527872f6ec:create

create index halodb.idx_gpm_linked_records_lmid on
    halodb.gom_process_master_linked_records (
        linked_master_id
    );

