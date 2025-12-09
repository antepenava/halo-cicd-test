-- liquibase formatted sql
-- changeset HALODB:1764329239467 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_sub_str_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_sub_str_sp_fk.sql:null:59ed61ac3db136571d274f7334bf01c92ab844d7:create

create index halodb.idx_mpd_sp_sub_str_sp_fk on
    halodb.mpd_sp (
        mpd_sp_subs_str_sp_id
    );

