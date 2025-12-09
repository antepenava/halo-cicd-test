-- liquibase formatted sql
-- changeset HALODB:1764329229685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_slc.sql:null:683766c8ed634eee3ad6c09871cf6e6ab73da374:create

create index halodb.idx_mpd_mp_slc on
    halodb.mpd_mp (
        sender_local_code
    );

