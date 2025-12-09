-- liquibase formatted sql
-- changeset HALODB:1764329221406 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_delete_log_entity_id.sql:null:3996ae82407bbc966038bd441c2edbc1531244af:create

create index halodb.idx_mpd_message_result_delete_log_entity_id on
    halodb.mpd_message_result_delete_log (
        entity_id
    );

