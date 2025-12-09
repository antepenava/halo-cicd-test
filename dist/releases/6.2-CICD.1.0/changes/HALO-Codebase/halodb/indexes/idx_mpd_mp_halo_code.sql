-- liquibase formatted sql
-- changeset HALODB:1764329223286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_halo_code.sql:null:2574cd5361d9500bd10517d6d10ae31b4d072c1b:create

create index halodb.idx_mpd_mp_halo_code on
    halodb.mpd_mp (
        halo_code
    );

