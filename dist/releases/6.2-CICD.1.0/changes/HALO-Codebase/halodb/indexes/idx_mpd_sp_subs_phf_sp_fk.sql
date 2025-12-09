-- liquibase formatted sql
-- changeset HALODB:1764329239524 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_subs_phf_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_subs_phf_sp_fk.sql:null:7209a1ef7cb8f3a494abad9f355f1a5f7947214c:create

create index halodb.idx_mpd_sp_subs_phf_sp_fk on
    halodb.mpd_sp (
        mpd_sp_subs_phf_sp_id
    );

