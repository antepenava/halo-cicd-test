-- liquibase formatted sql
-- changeset HALODB:1764329228372 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_slc.sql:null:ed4bca06826e7cd5cce9e2efbde3dc91422a5cef:create

create index halodb.idx_mpd_mp_pp_slc on
    halodb.mpd_mp_pp (
        sender_local_code
    );

