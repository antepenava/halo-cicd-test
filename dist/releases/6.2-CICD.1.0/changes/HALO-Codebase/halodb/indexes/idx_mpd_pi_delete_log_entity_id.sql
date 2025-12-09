-- liquibase formatted sql
-- changeset HALODB:1764329231044 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_delete_log_entity_id.sql:null:99f9fd8c71706484aae57924b29e1ee1e8ad7ec0:create

create index halodb.idx_mpd_pi_delete_log_entity_id on
    halodb.mpd_pi_delete_log (
        entity_id
    );

