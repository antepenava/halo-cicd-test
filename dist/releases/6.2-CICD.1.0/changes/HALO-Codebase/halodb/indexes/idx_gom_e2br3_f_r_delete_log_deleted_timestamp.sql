-- liquibase formatted sql
-- changeset HALODB:1764329123640 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_delete_log_deleted_timestamp.sql:null:0ffeabb4cf9af6161671f8e1da3a5b4902a05256:create

create index halodb.idx_gom_e2br3_f_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_f_r_delete_log (
        deleted_timestamp
    );

