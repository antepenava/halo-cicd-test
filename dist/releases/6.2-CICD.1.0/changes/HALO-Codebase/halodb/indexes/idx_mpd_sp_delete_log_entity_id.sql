-- liquibase formatted sql
-- changeset HALODB:1764329236569 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_delete_log_entity_id.sql:null:855c18e1c33ffb5ae36fff782eccd1a1aa012918:create

create index halodb.idx_mpd_sp_delete_log_entity_id on
    halodb.mpd_sp_delete_log (
        entity_id
    );

