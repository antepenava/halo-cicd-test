-- liquibase formatted sql
-- changeset HALODB:1764329217698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_name_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_name_slc.sql:null:52a596f50a96bedcdff75d9ab1178bbf20e3d902:create

create index halodb.idx_mp_name_slc on
    halodb.mpd_mp_name (
        sender_local_code
    );

