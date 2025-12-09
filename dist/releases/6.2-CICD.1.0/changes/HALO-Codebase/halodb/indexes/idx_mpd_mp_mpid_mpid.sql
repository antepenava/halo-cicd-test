-- liquibase formatted sql
-- changeset HALODB:1764329225076 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_mpid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_mpid.sql:null:883e38535f79c7480f30b330669076d716f0cde9:create

create index halodb.idx_mpd_mp_mpid_mpid on
    halodb.mpd_mp_mpid (
        public_mpid
    );

