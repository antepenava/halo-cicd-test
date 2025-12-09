-- liquibase formatted sql
-- changeset HALODB:1764329287529 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_package.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_package.sql:null:c92e5a0a10c4e85cbc62f6da2a497cccfd4636e2:create

create unique index halodb.pk_mpd_mp_package on
    halodb.mpd_mp_package (
        mpd_mp_package_id
    );

