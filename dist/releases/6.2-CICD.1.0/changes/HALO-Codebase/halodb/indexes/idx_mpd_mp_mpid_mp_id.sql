-- liquibase formatted sql
-- changeset HALODB:1764329225000 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_mp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_mp_id.sql:null:6507fcea6a54c19ea095efe60d250529fdfdd78f:create

create index halodb.idx_mpd_mp_mpid_mp_id on
    halodb.mpd_mp_mpid (
        mpd_mp_id
    );

