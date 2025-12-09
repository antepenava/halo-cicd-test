-- liquibase formatted sql
-- changeset HALODB:1764329226764 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_entity_id.sql:null:5235c8a79ac7b48b515be97a6ec74f517650ef76:create

create index halodb.idx_mpd_mp_pp_entity_id on
    halodb.mpd_mp_pp (
        entity_id
    );

