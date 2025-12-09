-- liquibase formatted sql
-- changeset HALODB:1764329116248 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_delete_log_deleted_timestamp.sql:null:5f108676cf257a2c4c2395a9d9609cc3de1e0c82:create

create index halodb.idx_gom_e2br3_c_1_10_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_1_10_r_delete_log (
        deleted_timestamp
    );

