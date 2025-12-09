-- liquibase formatted sql
-- changeset HALODB:1764329287413 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_ind.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_ind.sql:null:1838217f624579163e55cac89389cde60a4e1aa2:create

create unique index halodb.pk_mpd_mp_ind on
    halodb.mpd_mp_ind (
        mpd_mp_ind_id
    );

