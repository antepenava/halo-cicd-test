-- liquibase formatted sql
-- changeset HALODB:1764329122079 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_delete_log_entity_id.sql:null:3a2ae093560c5d06f0da68fa791a9edef8b3d009:create

create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_entity_id on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        entity_id
    );

