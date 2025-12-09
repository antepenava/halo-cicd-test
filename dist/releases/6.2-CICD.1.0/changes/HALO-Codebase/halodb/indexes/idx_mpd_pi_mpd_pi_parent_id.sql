-- liquibase formatted sql
-- changeset HALODB:1764329233962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_mpd_pi_parent_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_mpd_pi_parent_id.sql:null:e08d8e07c6020ab40716b67f998d0d323ab12d04:create

create index halodb.idx_mpd_pi_mpd_pi_parent_id on
    halodb.mpd_pi (
        mpd_pi_parent_id
    );

