-- liquibase formatted sql
-- changeset HALODB:1764329226266 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_package_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_package_last_modified_date.sql:null:5ab6adc0cfdccd6e69c2537b264f2ae7dced5577:create

create index halodb.idx_mpd_mp_package_last_modified_date on
    halodb.mpd_mp_package (
        last_modified_date
    );

