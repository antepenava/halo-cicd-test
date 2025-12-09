-- liquibase formatted sql
-- changeset HALODB:1764329287637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_pp_phpid.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_pp_phpid.sql:null:a29d3845519406b903a9f08b93d22db37b7d4d3d:create

create unique index halodb.pk_mpd_mp_pp_phpid on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_phpid_id
    );

