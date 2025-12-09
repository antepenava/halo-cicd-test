-- liquibase formatted sql
-- changeset HALODB:1764329108330 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_delete_log_deleted_timestamp.sql:null:ba46eadb4ca679d7a6df9956600c3051e21ecd60:create

create index halodb.idx_gom_agreements_delete_log_deleted_timestamp on
    halodb.gom_agreements_delete_log (
        deleted_timestamp
    );

