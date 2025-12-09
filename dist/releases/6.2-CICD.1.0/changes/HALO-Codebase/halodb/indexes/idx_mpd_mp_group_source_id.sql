-- liquibase formatted sql
-- changeset HALODB:1764329223080 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_source_id.sql:null:86d85e9b9b233ca11bd7cc715b4ed8ea7f4f7fec:create

create index halodb.idx_mpd_mp_group_source_id on
    halodb.mpd_mp_group (
        mpd_st_source_id
    );

