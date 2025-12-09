-- liquibase formatted sql
-- changeset HALODB:1764329222895 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_entity_id.sql:null:4206a9459be6c01682068457a3659727d5be3e26:create

create index halodb.idx_mpd_mp_group_entity_id on
    halodb.mpd_mp_group (
        entity_id
    );

