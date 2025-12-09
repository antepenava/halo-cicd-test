-- liquibase formatted sql
-- changeset HALODB:1764329151538 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_halo_bot_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_halo_bot_log_entity_id.sql:null:3a212c3497afe0d7f82ad511b55ceb8a7ff692f4:create

create index halodb.idx_halo_bot_log_entity_id on
    halodb.halo_bot_log (
        entity_id
    );

