-- liquibase formatted sql
-- changeset HALODB:1764329105831 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_x_term_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_x_term_delete_log_entity_id.sql:null:8afe132704169ab8f7b89fdc6269666287a913ce:create

create index halodb.idx_gmdn_ct_x_term_delete_log_entity_id on
    halodb.gmdn_ct_x_term_delete_log (
        entity_id
    );

