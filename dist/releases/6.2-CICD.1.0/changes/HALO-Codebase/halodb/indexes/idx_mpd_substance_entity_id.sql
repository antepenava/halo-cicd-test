-- liquibase formatted sql
-- changeset HALODB:1764329244303 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_entity_id.sql:null:5ff29cba913f7d355f3c6e4d42303213de8068ad:create

create index halodb.idx_mpd_substance_entity_id on
    halodb.mpd_substance (
        entity_id
    );

