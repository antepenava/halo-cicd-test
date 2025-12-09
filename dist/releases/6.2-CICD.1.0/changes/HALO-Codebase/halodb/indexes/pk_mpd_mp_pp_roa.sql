-- liquibase formatted sql
-- changeset HALODB:1764329287748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_pp_roa.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_pp_roa.sql:null:99664499fa9041a59afd74af15b672f8148cda3e:create

create unique index halodb.pk_mpd_mp_pp_roa on
    halodb.mpd_mp_pp_roa (
        mpd_mp_pp_roa_id
    );

