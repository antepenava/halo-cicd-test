-- liquibase formatted sql
-- changeset HALODB:1764329224937 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_last_modified_date.sql:null:4f1e210910b95a8eac446015ea0916039c9438a9:create

create index halodb.idx_mpd_mp_mpid_last_modified_date on
    halodb.mpd_mp_mpid (
        last_modified_date
    );

