-- liquibase formatted sql
-- changeset HALODB:1764329230082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_msg_res_entity_type_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_msg_res_entity_type_code.sql:null:529580a892f5692ee655a4b6d6c5f62b11b6c452:create

create index halodb.idx_mpd_msg_res_entity_type_code on
    halodb.mpd_message_result (
        entity_type_code
    );

