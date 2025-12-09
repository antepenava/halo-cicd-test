-- liquibase formatted sql
-- changeset HALODB:1764329123303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_entity_id.sql:null:bb42360ce03613e04f6758287527aa06859519fb:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_entity_id on
    halodb.gom_e2br3_e_x_references_delete_log (
        entity_id
    );

