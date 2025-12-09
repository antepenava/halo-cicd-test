-- liquibase formatted sql
-- changeset HALODB:1764329105023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_delete_log_deleted_timestamp.sql:null:7f1ae90dfca1eceda766bd3c873e9efc75267d7e:create

create index halodb.idx_gmdn_ct_delete_log_deleted_timestamp on
    halodb.gmdn_ct_delete_log (
        deleted_timestamp
    );

