-- liquibase formatted sql
-- changeset HALODB:1764329245091 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_halo_code.sql:null:ce34f4fe5179032518037521cb75883d7ddef3fb:create

create index halodb.idx_mpd_substance_halo_code on
    halodb.mpd_substance (
        halo_code
    );

