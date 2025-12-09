-- liquibase formatted sql
-- changeset HALODB:1764329244987 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_entity_id.sql:null:823f2864b36b5b87bcdd1e4819eb16669facf462:create

create index halodb.idx_mpd_substance_group_substance_entity_id on
    halodb.mpd_substance_group_substance (
        entity_id
    );

