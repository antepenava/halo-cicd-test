-- liquibase formatted sql
-- changeset HALODB:1764329221568 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_entity_id.sql:null:ece594f59fe4c9a8157eb25bba66e3136e33381d:create

create index halodb.idx_mpd_message_result_entity_id on
    halodb.mpd_message_result (
        entity_id
    );

