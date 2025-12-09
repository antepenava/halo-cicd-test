-- liquibase formatted sql
-- changeset HALODB:1764329239648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_subs_str_phf_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_subs_str_phf_sp_fk.sql:null:f2f1b3da3417cf8ff0c98667639c0fe543b34c92:create

create index halodb.idx_mpd_sp_subs_str_phf_sp_fk on
    halodb.mpd_sp (
        mpd_sp_subs_str_phf_sp_id
    );

