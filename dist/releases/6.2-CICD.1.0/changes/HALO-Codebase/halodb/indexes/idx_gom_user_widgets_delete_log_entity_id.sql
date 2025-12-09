-- liquibase formatted sql
-- changeset HALODB:1764329145621 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_delete_log_entity_id.sql:null:67e1285cb759a4f4963f5fe5f94c5c30eec31a59:create

create index halodb.idx_gom_user_widgets_delete_log_entity_id on
    halodb.gom_user_widgets_delete_log (
        entity_id
    );

