-- liquibase formatted sql
-- changeset HALODB:1764329241177 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_slc.sql:null:23c204d9dc8be39790a2e40c0ebe91b744d97bfe:create

create index halodb.idx_mpd_st_atc_slc on
    halodb.mpd_st_atc (
        sender_local_code
    );

