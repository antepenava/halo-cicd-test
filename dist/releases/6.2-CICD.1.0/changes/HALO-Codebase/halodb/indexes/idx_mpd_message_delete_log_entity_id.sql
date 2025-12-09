-- liquibase formatted sql
-- changeset HALODB:1764329220804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_delete_log_entity_id.sql:null:323ed80e2c464abcd78c2f592a1c2cf5d4100194:create

create index halodb.idx_mpd_message_delete_log_entity_id on
    halodb.mpd_message_delete_log (
        entity_id
    );

