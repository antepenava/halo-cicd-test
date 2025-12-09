-- liquibase formatted sql
-- changeset HALODB:1764329245690 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_entity_id.sql:null:8e72a218903b440953c265c7aa2b9ebf7388d0f0:create

create index halodb.idx_mpd_substance_name_entity_id on
    halodb.mpd_substance_name (
        entity_id
    );

