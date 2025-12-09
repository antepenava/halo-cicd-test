-- liquibase formatted sql
-- changeset HALODB:1764329222174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_mpd_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_mpd_mp_id.sql:null:07570fcd8cd24c89b36b36597be3199624c49b59:create

create index halodb.idx_mpd_mp_atc_mpd_mp_id on
    halodb.mpd_mp_atc (
        mpd_mp_id
    );

