-- liquibase formatted sql
-- changeset HALODB:1764329229799 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_src.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_src.sql:null:64b80c67527e4ab2a903d9a688f66e825c0cae63:create

create index halodb.idx_mpd_mp_src on
    halodb.mpd_mp (
        mpd_st_source_id
    );

