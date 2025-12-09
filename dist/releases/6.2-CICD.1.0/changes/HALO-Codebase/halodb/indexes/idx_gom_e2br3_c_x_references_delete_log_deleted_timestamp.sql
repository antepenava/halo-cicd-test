-- liquibase formatted sql
-- changeset HALODB:1764329118984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_deleted_timestamp.sql:null:709f20b3d6de262a08c0d4a12eabd04c68d16200:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_x_references_delete_log (
        deleted_timestamp
    );

