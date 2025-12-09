-- liquibase formatted sql
-- changeset HALODB:1764329243492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_mr_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_mr_ak.sql:null:b1c36b12dde10e3b39beb4fe33fc1ee488c0eedb:create

create unique index halodb.idx_mpd_sub_grp_mr_ak on
    halodb.mpd_substance_group (
        master_id,
        revision
    );

