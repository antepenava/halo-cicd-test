-- liquibase formatted sql
-- changeset HALODB:1764329223148 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_grp_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_grp_master_id.sql:null:b84ef24fdf3801ecece0fda0841cf5a562a775be:create

create index halodb.idx_mpd_mp_grp_master_id on
    halodb.mpd_mp_group (
        master_id
    );

