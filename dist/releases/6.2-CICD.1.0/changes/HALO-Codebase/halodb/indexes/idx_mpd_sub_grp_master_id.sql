-- liquibase formatted sql
-- changeset HALODB:1764329243376 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_master_id.sql:null:6c97b8580a1d3ceecd9ec1c506c5406be3d7dda8:create

create index halodb.idx_mpd_sub_grp_master_id on
    halodb.mpd_substance_group (
        master_id
    );

