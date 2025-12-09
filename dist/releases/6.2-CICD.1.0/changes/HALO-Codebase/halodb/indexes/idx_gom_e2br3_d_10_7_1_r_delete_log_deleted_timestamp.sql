-- liquibase formatted sql
-- changeset HALODB:1764329119289 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_timestamp.sql:null:9a73201e09b614e52eec0226680da065b5366807:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_10_7_1_r_delete_log (
        deleted_timestamp
    );

