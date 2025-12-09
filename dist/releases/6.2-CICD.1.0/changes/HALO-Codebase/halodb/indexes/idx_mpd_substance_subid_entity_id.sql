-- liquibase formatted sql
-- changeset HALODB:1764329247545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_entity_id.sql:null:3e5b5ca799f8a9f2f1cca373ec5d708acd03ffa7:create

create index halodb.idx_mpd_substance_subid_entity_id on
    halodb.mpd_substance_subid (
        entity_id
    );

