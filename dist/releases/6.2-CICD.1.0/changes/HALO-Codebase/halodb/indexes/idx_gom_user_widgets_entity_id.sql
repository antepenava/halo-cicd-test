-- liquibase formatted sql
-- changeset HALODB:1764329145756 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_widgets_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_widgets_entity_id.sql:null:871f521969baaaa5b6da56154816ea19f9ef90da:create

create index halodb.idx_gom_user_widgets_entity_id on
    halodb.gom_user_widgets (
        entity_id
    );

