-- liquibase formatted sql
-- changeset HALODB:1764329243545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sub_grp_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sub_grp_slc.sql:null:42665f6b5ff66f0729469c7301c11d21fd364dd0:create

create index halodb.idx_mpd_sub_grp_slc on
    halodb.mpd_substance_group (
        sender_local_code
    );

