-- liquibase formatted sql
-- changeset HALODB:1764329094465 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_mpd_substance_prn.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_mpd_substance_prn.sql:null:05f6adb046a6fc7d68dd36d4b619a626b3bca48d:create

create index halodb.cidx_mpd_substance_prn on
    halodb.mpd_substance (
        substance_preferred_name
    )
        indextype is ctxsys.context;

