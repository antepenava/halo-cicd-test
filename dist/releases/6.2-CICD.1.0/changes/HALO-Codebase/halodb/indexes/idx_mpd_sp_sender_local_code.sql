-- liquibase formatted sql
-- changeset HALODB:1764329239342 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_sender_local_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_sender_local_code.sql:null:d11347254e9ce7e0cfa05469828a3cc5e888cbfe:create

create index halodb.idx_mpd_sp_sender_local_code on
    halodb.mpd_sp (
        sender_local_code
    );

