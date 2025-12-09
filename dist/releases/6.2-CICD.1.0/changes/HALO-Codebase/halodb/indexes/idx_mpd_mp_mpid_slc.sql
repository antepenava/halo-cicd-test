-- liquibase formatted sql
-- changeset HALODB:1764329225145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_slc.sql:null:89a7c4a0dc3ad1d56937bb4c15dd6feb8215c4d3:create

create index halodb.idx_mpd_mp_mpid_slc on
    halodb.mpd_mp_mpid (
        sender_local_code
    );

