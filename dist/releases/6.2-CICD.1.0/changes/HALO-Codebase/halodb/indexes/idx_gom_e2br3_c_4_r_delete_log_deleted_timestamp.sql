-- liquibase formatted sql
-- changeset HALODB:1764329117836 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_delete_log_deleted_timestamp.sql:null:d25946be51499d10ca7a18392ffc6ebcadf35c55:create

create index halodb.idx_gom_e2br3_c_4_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_4_r_delete_log (
        deleted_timestamp
    );

