-- liquibase formatted sql
-- changeset HALODB:1764329149765 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_coreprocess.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_coreprocess.sql:null:5dc7fd0305b5cc74ba710f23dce62d950545861d:create

create index halodb.idx_gpm_coreprocess on
    halodb.gom_process_master (
        master_coreprocess
    );

