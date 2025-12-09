-- liquibase formatted sql
-- changeset HALODB:1764329243314 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_last_modified_date.sql:null:36e17b50100e8cfa3e0f736457d050f313535e59:create

create index halodb.idx_mpd_sub_grp_last_modified_date on
    halodb.mpd_substance_group (
        last_modified_date
    );

