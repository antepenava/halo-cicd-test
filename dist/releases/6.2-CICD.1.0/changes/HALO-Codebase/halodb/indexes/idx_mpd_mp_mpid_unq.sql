-- liquibase formatted sql
-- changeset HALODB:1764329225304 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_unq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_unq.sql:null:4d9c5991bf233533a58ae6259d56ea82ec6f466e:create

create unique index halodb.idx_mpd_mp_mpid_unq on
    halodb.mpd_mp_mpid (
        mpd_mp_id,
        mpd_st_source_id,
        public_mpid
    );

