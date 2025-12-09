-- liquibase formatted sql
-- changeset HALODB:1764329243600 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_sub_grp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_sub_grp_id.sql:null:5e193f8c4a0b6d5d1f1fb6cdb9fc6e38ca132cd7:create

create index halodb.idx_mpd_sub_grp_sub_grp_id on
    halodb.mpd_substance_group_substance (
        mpd_substance_group_id
    );

