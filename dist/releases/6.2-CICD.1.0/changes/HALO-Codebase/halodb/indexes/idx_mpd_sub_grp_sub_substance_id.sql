-- liquibase formatted sql
-- changeset HALODB:1764329243660 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_sub_substance_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_sub_substance_id.sql:null:4b438eaa2b1b0e2f50c51b1f9af30ddbc5d8adc2:create

create index halodb.idx_mpd_sub_grp_sub_substance_id on
    halodb.mpd_substance_group_substance (
        mpd_substance_id
    );

