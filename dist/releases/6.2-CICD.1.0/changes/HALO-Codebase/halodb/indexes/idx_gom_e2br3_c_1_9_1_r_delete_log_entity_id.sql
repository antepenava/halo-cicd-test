-- liquibase formatted sql
-- changeset HALODB:1764329117141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_delete_log_entity_id.sql:null:b399280b62e7e7dc07c28a90136d3d2f01f2d97b:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_delete_log_entity_id on
    halodb.gom_e2br3_c_1_9_1_r_delete_log (
        entity_id
    );

