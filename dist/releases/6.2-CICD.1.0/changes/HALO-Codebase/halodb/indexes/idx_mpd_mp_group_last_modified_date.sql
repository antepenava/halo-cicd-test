-- liquibase formatted sql
-- changeset HALODB:1764329223014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_last_modified_date.sql:null:495c297ec0b3f049fc9d4312f8f019e739228c8c:create

create index halodb.idx_mpd_mp_group_last_modified_date on
    halodb.mpd_mp_group (
        last_modified_date
    );

