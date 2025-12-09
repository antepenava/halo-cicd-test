-- liquibase formatted sql
-- changeset HALODB:1764329216186 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_similar_incidents_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_similar_incidents_delete_log_entity_id.sql:null:128fa79d9e87e49624b43e9802d17d9a471c164b:create

create index halodb.idx_mir_similar_incidents_delete_log_entity_id on
    halodb.mir_similar_incidents_delete_log (
        entity_id
    );

