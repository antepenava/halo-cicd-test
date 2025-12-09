-- liquibase formatted sql
-- changeset HALODB:1764329220944 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_entity_id.sql:null:404bdb42cdcfda9de7a5fa7f14d36c5cec6e0c57:create

create index halodb.idx_mpd_message_entity_id on
    halodb.mpd_message (
        entity_id
    );

