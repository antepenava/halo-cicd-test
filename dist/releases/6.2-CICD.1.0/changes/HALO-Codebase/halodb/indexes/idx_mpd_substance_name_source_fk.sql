-- liquibase formatted sql
-- changeset HALODB:1764329246728 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_source_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_source_fk.sql:null:92d0bd56924a2bbc2b1bc0b09e37920ba2682e5b:create

create index halodb.idx_mpd_substance_name_source_fk on
    halodb.mpd_substance_name (
        mpd_st_source_id
    );

