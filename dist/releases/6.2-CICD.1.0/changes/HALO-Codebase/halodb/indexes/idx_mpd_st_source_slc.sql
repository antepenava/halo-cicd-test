-- liquibase formatted sql
-- changeset HALODB:1764329243142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_slc.sql:null:271d3c61adcb40e5f84b3716b044abc2ef4814b3:create

create index halodb.idx_mpd_st_source_slc on
    halodb.mpd_st_source (
        sender_local_code
    );

