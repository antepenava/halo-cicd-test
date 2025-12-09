-- liquibase formatted sql
-- changeset HALODB:1764329133735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_delete_log_deleted_timestamp.sql:null:3edc7b123e11c86bb4b65d1a245b0d9f8bc7d919:create

create index halodb.idx_gom_orgentities_delete_log_deleted_timestamp on
    halodb.gom_orgentities_delete_log (
        deleted_timestamp
    );

