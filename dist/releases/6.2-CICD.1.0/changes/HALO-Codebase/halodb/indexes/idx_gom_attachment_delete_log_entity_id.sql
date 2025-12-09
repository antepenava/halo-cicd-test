-- liquibase formatted sql
-- changeset HALODB:1764329108813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_delete_log_entity_id.sql:null:73cf8b361dbda20f54ca8a9a6a7df416772b9cb7:create

create index halodb.idx_gom_attachment_delete_log_entity_id on
    halodb.gom_attachment_delete_log (
        entity_id
    );

