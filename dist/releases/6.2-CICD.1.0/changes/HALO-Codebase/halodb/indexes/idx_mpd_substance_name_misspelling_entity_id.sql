-- liquibase formatted sql
-- changeset HALODB:1764329246113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_entity_id.sql:null:57fdf853f57b0343bf4a05069e0d042855ac365e:create

create index halodb.idx_mpd_substance_name_misspelling_entity_id on
    halodb.mpd_substance_name_misspelling (
        entity_id
    );

