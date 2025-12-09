-- liquibase formatted sql
-- changeset HALODB:1764329150422 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_createtime.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_createtime.sql:null:40898956c3cfc859256a7f504c32218e6ef342e8:create

create index halodb.idx_gpm_master_createtime on
    halodb.gom_process_master (
        master_createtime
    );

