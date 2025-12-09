-- liquibase formatted sql
-- changeset HALODB:1764329105077 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_delete_log_entity_id.sql:null:1d099e03474cf1fc86264d081286715fe136ea57:create

create index halodb.idx_gmdn_ct_delete_log_entity_id on
    halodb.gmdn_ct_delete_log (
        entity_id
    );

