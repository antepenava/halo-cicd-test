-- liquibase formatted sql
-- changeset HALODB:1764329247803 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_public_subid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_public_subid.sql:null:c80eea54a963e819b8d0ae785811c44e58648864:create

create index halodb.idx_mpd_substance_subid_public_subid on
    halodb.mpd_substance_subid (
        public_subid
    );

