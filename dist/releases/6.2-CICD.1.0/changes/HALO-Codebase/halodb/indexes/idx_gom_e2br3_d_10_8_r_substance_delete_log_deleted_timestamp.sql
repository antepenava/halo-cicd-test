-- liquibase formatted sql
-- changeset HALODB:1764329120079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_timestamp.sql:null:109bdef746a9a0f6eb4e4668fa83341fdc6ad263:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        deleted_timestamp
    );

