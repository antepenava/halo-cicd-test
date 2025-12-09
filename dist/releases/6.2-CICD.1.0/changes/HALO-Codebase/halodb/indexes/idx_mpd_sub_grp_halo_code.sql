-- liquibase formatted sql
-- changeset HALODB:1764329243254 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_halo_code.sql:null:f0f00f2af895e5643d6d4e19236016eef5caafd7:create

create index halodb.idx_mpd_sub_grp_halo_code on
    halodb.mpd_substance_group (
        halo_code
    );

