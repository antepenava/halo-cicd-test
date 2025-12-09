-- liquibase formatted sql
-- changeset HALODB:1764329245299 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_mpd_st_source_id.sql:null:833ec49d647042b12aeea7a6def0747be73be841:create

create index halodb.idx_mpd_substance_mpd_st_source_id on
    halodb.mpd_substance (
        mpd_st_source_id
    );

