-- liquibase formatted sql
-- changeset HALODB:1764329127671 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_delete_log_deleted_by.sql:null:b717e00621f61b4e35028cb53a924a836ea220aa:create

create index halodb.idx_gom_e2br3_h_5_r_delete_log_deleted_by on
    halodb.gom_e2br3_h_5_r_delete_log (
        deleted_by
    );

