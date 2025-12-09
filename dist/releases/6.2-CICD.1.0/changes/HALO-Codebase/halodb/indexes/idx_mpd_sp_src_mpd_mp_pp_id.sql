-- liquibase formatted sql
-- changeset HALODB:1764329239411 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_src_mpd_mp_pp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_src_mpd_mp_pp_id.sql:null:a85d9e978211cfa777c3a7f0cae31acbbde9478d:create

create index halodb.idx_mpd_sp_src_mpd_mp_pp_id on
    halodb.mpd_sp (
        sp_src_mpd_mp_pp_id
    );

