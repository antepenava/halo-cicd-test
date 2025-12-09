-- liquibase formatted sql
-- changeset HALODB:1764329287311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_atc.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_atc.sql:null:c191fb5d2d34e1347309d622092efb0bf2c42e83:create

create unique index halodb.pk_mpd_mp_atc on
    halodb.mpd_mp_atc (
        mpd_mp_atc_id
    );

