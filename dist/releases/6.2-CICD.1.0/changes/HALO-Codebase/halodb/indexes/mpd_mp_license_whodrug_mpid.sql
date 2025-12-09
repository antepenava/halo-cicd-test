-- liquibase formatted sql
-- changeset HALODB:1764329287140 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\mpd_mp_license_whodrug_mpid.sql
-- sqlcl_snapshot src/database/halodb/indexes/mpd_mp_license_whodrug_mpid.sql:null:d43ac568089e4cca68951824e2b890181e225856:create

create index halodb.mpd_mp_license_whodrug_mpid on
    halodb.mpd_mp_license (
        whodrug_mpid
    );

