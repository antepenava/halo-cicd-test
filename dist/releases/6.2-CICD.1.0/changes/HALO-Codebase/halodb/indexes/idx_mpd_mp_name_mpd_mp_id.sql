-- liquibase formatted sql
-- changeset HALODB:1764329225822 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_mpd_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_mpd_mp_id.sql:null:dced0f2a94aa95f0588bde5ffc76111ac86dca1b:create

create index halodb.idx_mpd_mp_name_mpd_mp_id on
    halodb.mpd_mp_name (
        mpd_mp_id
    );

