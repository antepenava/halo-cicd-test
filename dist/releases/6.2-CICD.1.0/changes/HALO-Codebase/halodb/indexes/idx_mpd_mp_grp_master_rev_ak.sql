-- liquibase formatted sql
-- changeset HALODB:1764329223218 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_grp_master_rev_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_grp_master_rev_ak.sql:null:fbcb7c82a9de004bb4ffb6c973ef7300b1a97ec4:create

create unique index halodb.idx_mpd_mp_grp_master_rev_ak on
    halodb.mpd_mp_group (
        master_id,
        revision
    );

