-- liquibase formatted sql
-- changeset HALODB:1764329222955 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_halo_code.sql:null:a26b4a8d5bcf5079af6c32d8aa70982e1754c1b7:create

create index halodb.idx_mpd_mp_group_halo_code on
    halodb.mpd_mp_group (
        halo_code
    );

