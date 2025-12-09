-- liquibase formatted sql
-- changeset HALODB:1764329226821 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_halo_code.sql:null:f5e8533b3c0958d15ab8ac6b06d2f1459cf20043:create

create unique index halodb.idx_mpd_mp_pp_halo_code on
    halodb.mpd_mp_pp (
        halo_code
    );

