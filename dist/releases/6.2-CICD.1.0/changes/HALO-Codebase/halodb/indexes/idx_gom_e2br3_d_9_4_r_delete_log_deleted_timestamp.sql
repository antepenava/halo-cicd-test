-- liquibase formatted sql
-- changeset HALODB:1764329122023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_delete_log_deleted_timestamp.sql:null:2257b6a3d96543d128450d3265b5ac2972de4891:create

create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        deleted_timestamp
    );

