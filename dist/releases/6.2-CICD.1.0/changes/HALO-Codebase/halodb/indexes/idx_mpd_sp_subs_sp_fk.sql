-- liquibase formatted sql
-- changeset HALODB:1764329239586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_subs_sp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_subs_sp_fk.sql:null:a88d6181378edcfba662302878eee3391c62bc9d:create

create index halodb.idx_mpd_sp_subs_sp_fk on
    halodb.mpd_sp (
        mpd_sp_subs_sp_id
    );

