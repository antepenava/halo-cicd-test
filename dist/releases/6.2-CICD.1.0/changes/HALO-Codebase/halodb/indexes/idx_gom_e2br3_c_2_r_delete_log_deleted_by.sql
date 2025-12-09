-- liquibase formatted sql
-- changeset HALODB:1764329117354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_delete_log_deleted_by.sql:null:5d2e12f29f43479d035868ca7d4fa80103366583:create

create index halodb.idx_gom_e2br3_c_2_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_2_r_delete_log (
        deleted_by
    );

