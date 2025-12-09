-- liquibase formatted sql
-- changeset HALODB:1764329243197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_base_sub_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_base_sub_halo_code.sql:null:cae5a750abcc2da7a4659fa950265e1ac8ab3e71:create

create index halodb.idx_mpd_sub_grp_base_sub_halo_code on
    halodb.mpd_substance_group (
        base_substance_halo_code
    );

