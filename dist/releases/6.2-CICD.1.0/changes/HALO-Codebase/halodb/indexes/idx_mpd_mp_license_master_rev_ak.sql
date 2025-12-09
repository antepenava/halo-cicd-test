-- liquibase formatted sql
-- changeset HALODB:1764329224428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_master_rev_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_master_rev_ak.sql:null:06e03f7fbc19ae4d514fd45cd3155535f3ab6060:create

create unique index halodb.idx_mpd_mp_license_master_rev_ak on
    halodb.mpd_mp_license (
        master_id,
        revision
    );

