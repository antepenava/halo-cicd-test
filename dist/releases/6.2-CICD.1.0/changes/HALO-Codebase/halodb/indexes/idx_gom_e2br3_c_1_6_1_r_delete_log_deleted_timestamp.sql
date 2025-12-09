-- liquibase formatted sql
-- changeset HALODB:1764329116697 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_timestamp.sql:null:ecc4ce3df4e9606c2a0570f2c52aca7b885eb5a1:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        deleted_timestamp
    );

