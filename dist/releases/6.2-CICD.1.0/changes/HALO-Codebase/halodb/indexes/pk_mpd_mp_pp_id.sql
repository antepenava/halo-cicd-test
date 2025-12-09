-- liquibase formatted sql
-- changeset HALODB:1764329287588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_pp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_pp_id.sql:null:10ef3ce4e2d85f51edd07f1b6b3422bafc1ed58a:create

create unique index halodb.pk_mpd_mp_pp_id on
    halodb.mpd_mp_pp (
        mpd_mp_pp_id
    );

