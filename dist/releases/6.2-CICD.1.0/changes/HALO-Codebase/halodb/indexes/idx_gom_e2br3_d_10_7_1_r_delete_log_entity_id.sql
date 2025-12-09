-- liquibase formatted sql
-- changeset HALODB:1764329119343 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_delete_log_entity_id.sql:null:8f1e4ebc58532aa87ff0dc6f0920b7474766f433:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_delete_log_entity_id on
    halodb.gom_e2br3_d_10_7_1_r_delete_log (
        entity_id
    );

