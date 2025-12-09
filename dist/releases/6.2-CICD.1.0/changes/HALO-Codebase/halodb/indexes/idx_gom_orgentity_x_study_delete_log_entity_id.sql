-- liquibase formatted sql
-- changeset HALODB:1764329135199 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_delete_log_entity_id.sql:null:d8f9dd0e3a66e9e3ab31114c596c12b21cbba941:create

create index halodb.idx_gom_orgentity_x_study_delete_log_entity_id on
    halodb.gom_orgentity_x_study_delete_log (
        entity_id
    );

