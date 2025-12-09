-- liquibase formatted sql
-- changeset HALODB:1764329222111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_last_modified_date.sql:null:9dbfe1997b89ef14b07687b3a28646308f498b34:create

create index halodb.idx_mpd_mp_atc_last_modified_date on
    halodb.mpd_mp_atc (
        last_modified_date
    );

