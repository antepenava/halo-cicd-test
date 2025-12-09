-- liquibase formatted sql
-- changeset HALODB:1764329109807 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_capa_x_group_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_capa_x_group_delete_log_entity_id.sql:null:e35da38b7b76b25f82241648398c893bdf0480af:create

create index halodb.idx_gom_capa_x_group_delete_log_entity_id on
    halodb.gom_capa_x_group_delete_log (
        entity_id
    );

