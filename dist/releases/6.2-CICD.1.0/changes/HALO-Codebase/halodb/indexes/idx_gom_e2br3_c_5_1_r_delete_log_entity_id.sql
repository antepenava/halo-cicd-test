-- liquibase formatted sql
-- changeset HALODB:1764329118298 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_delete_log_entity_id.sql:null:5de78af91d4ed6d2694bdb32d9f5110ff9d4874b:create

create index halodb.idx_gom_e2br3_c_5_1_r_delete_log_entity_id on
    halodb.gom_e2br3_c_5_1_r_delete_log (
        entity_id
    );

