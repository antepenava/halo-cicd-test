-- liquibase formatted sql
-- changeset HALODB:1764329226651 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_delete_log_entity_id.sql:null:c62db23c17898c83669559c2a6a83d5f72355150:create

create index halodb.idx_mpd_mp_pp_delete_log_entity_id on
    halodb.mpd_mp_pp_delete_log (
        entity_id
    );

