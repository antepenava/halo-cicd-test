-- liquibase formatted sql
-- changeset HALODB:1764329239708 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_substance_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_substance_id.sql:null:1da7394792e435f61efbfead9c5d9a95b445c0b8:create

create index halodb.idx_mpd_sp_substance_id on
    halodb.mpd_sp (
        mpd_substance_id
    );

