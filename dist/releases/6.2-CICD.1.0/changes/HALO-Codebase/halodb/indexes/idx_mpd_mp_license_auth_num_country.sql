-- liquibase formatted sql
-- changeset HALODB:1764329223786 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_auth_num_country.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_auth_num_country.sql:null:39a6c057e7daffd45001da8fcab00f1a7676694b:create

create index halodb.idx_mpd_mp_license_auth_num_country on
    halodb.mpd_mp_license (
        auth_num,
        auth_country_code
    );

