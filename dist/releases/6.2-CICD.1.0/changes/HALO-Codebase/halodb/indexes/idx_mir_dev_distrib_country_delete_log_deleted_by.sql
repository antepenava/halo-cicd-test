-- liquibase formatted sql
-- changeset HALODB:1764329204653 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_dev_distrib_country_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_dev_distrib_country_delete_log_deleted_by.sql:null:9e98e5c44776cf7842fccb8bf5efe58fbd7aa636:create

create index halodb.idx_mir_dev_distrib_country_delete_log_deleted_by on
    halodb.mir_dev_distrib_country_delete_log (
        deleted_by
    );

