-- liquibase formatted sql
-- changeset HALODB:1764329224296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_halo_code.sql:null:6a41205485e0a79bbdb0d35b92eefefff530bfb7:create

create index halodb.idx_mpd_mp_license_halo_code on
    halodb.mpd_mp_license (
        halo_code
    );

