-- liquibase formatted sql
-- changeset HALODB:1764329120967 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_delete_log_entity_id.sql:null:40ea8a337c4857c834c9bd7430bf42fc9945aee1:create

create index halodb.idx_gom_e2br3_d_8_r_delete_log_entity_id on
    halodb.gom_e2br3_d_8_r_delete_log (
        entity_id
    );

