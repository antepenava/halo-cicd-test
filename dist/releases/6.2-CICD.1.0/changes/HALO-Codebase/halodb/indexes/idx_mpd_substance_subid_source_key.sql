-- liquibase formatted sql
-- changeset HALODB:1764329247927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_source_key.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_source_key.sql:null:2fa7c818fa2d9ecdc3ea2ca151cef9f8f82ea21d:create

create index halodb.idx_mpd_substance_subid_source_key on
    halodb.mpd_substance_subid (
        mpd_st_source_id,
        sender_local_code
    );

