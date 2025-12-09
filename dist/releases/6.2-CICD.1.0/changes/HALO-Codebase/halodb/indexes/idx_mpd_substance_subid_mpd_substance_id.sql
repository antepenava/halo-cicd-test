-- liquibase formatted sql
-- changeset HALODB:1764329247737 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_mpd_substance_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_mpd_substance_id.sql:null:e2ae8abfdd156c162affb82a6ba4f4b4b66039c5:create

create index halodb.idx_mpd_substance_subid_mpd_substance_id on
    halodb.mpd_substance_subid (
        mpd_substance_id
    );

