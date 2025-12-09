-- liquibase formatted sql
-- changeset HALODB:1764329244195 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_delete_log_entity_id.sql:null:83a79f3f3e1826cc9818ac0c7ae9d10880d92780:create

create index halodb.idx_mpd_substance_delete_log_entity_id on
    halodb.mpd_substance_delete_log (
        entity_id
    );

