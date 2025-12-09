-- liquibase formatted sql
-- changeset HALODB:1764329150531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_deactivated.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_deactivated.sql:null:98cd6dcbb6b449b77bbbbaf25c451b7bfc8cbf2c:create

create index halodb.idx_gpm_master_deactivated on
    halodb.gom_process_master (
        master_deactivated
    );

