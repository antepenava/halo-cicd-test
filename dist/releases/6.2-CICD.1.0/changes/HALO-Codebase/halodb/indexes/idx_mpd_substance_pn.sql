-- liquibase formatted sql
-- changeset HALODB:1764329247039 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_pn.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_pn.sql:null:6358553a364554159a2b2ccaa4700b2366c73cec:create

create index halodb.idx_mpd_substance_pn on
    halodb.mpd_substance (
        substance_preferred_name
    );

