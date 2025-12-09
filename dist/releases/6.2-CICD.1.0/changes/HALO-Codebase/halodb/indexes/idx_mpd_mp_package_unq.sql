-- liquibase formatted sql
-- changeset HALODB:1764329226365 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_unq.sql:null:ab95180d488cb7fd86ca523d58d18aeb3b1f867b:create

create unique index halodb.idx_mpd_mp_package_unq on
    halodb.mpd_mp_package (
        mpd_mp_id,
        package_description
    );

