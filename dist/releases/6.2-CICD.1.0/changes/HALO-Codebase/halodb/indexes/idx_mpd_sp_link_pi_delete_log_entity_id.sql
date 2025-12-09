-- liquibase formatted sql
-- changeset HALODB:1764329238299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_delete_log_entity_id.sql:null:714edfe0781eb51efa1b7e12c0aa76a1b51c5174:create

create index halodb.idx_mpd_sp_link_pi_delete_log_entity_id on
    halodb.mpd_sp_link_pi_delete_log (
        entity_id
    );

