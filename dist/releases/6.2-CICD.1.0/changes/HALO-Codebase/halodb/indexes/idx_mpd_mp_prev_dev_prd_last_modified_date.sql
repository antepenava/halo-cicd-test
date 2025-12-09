-- liquibase formatted sql
-- changeset HALODB:1764329229502 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_last_modified_date.sql:null:aa92eaa210826fff3df5e101b41965be29ed6436:create

create index halodb.idx_mpd_mp_prev_dev_prd_last_modified_date on
    halodb.mpd_mp_prev_dev_prd (
        last_modified_date
    );

