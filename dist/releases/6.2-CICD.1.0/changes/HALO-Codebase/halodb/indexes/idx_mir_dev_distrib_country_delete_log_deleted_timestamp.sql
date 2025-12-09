-- liquibase formatted sql
-- changeset HALODB:1764329204787 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_delete_log_deleted_timestamp.sql:null:29bec2ed361fffae1b9522246fa40aaaf3de5a63:create

create index halodb.idx_mir_dev_distrib_country_delete_log_deleted_timestamp on
    halodb.mir_dev_distrib_country_delete_log (
        deleted_timestamp
    );

