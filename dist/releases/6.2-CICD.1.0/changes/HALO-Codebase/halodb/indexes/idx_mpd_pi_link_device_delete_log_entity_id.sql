-- liquibase formatted sql
-- changeset HALODB:1764329231967 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_device_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_device_delete_log_entity_id.sql:null:73e49d5d9095a54547a3c461014fabe1a5f51e15:create

create index halodb.idx_mpd_pi_link_device_delete_log_entity_id on
    halodb.mpd_pi_link_device_delete_log (
        entity_id
    );

