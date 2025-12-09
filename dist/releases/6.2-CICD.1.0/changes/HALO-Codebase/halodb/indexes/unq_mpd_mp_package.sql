-- liquibase formatted sql
-- changeset HALODB:1764329288259 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_mp_package.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_mp_package.sql:null:c5a2e3231cc87adafd379e8868743d147424b32f:create

create index halodb.unq_mpd_mp_package on
    halodb.mpd_mp_package (
        package_description
    );

