-- liquibase formatted sql
-- changeset HALODB:1764329245247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_mpd_sp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_mpd_sp_id.sql:null:48740698dc4d78ed6af4e9052760922d8fe4dcc3:create

create index halodb.idx_mpd_substance_mpd_sp_id on
    halodb.mpd_substance (
        mpd_sp_id
    );

