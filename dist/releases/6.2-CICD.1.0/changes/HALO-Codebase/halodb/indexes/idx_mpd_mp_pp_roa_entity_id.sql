-- liquibase formatted sql
-- changeset HALODB:1764329228242 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_entity_id.sql:null:8ad92f598a9e3f063db7435f6d889a4dd1e96311:create

create index halodb.idx_mpd_mp_pp_roa_entity_id on
    halodb.mpd_mp_pp_roa (
        entity_id
    );

