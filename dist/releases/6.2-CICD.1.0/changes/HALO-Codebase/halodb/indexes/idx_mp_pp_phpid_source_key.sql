-- liquibase formatted sql
-- changeset HALODB:1764329218020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_pp_phpid_source_key.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_pp_phpid_source_key.sql:null:4eef7a011f88f729ff9c49a0066074cd3c79eae1:create

create index halodb.idx_mp_pp_phpid_source_key on
    halodb.mpd_mp_pp_phpid (
        sender_local_code
    );

