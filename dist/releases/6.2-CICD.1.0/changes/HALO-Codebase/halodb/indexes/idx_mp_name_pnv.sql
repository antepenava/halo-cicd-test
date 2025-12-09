-- liquibase formatted sql
-- changeset HALODB:1764329217633 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_name_pnv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_name_pnv.sql:null:caa9c2ac84078dc05ba23df577803d90e0fc8cb2:create

create index halodb.idx_mp_name_pnv on
    halodb.mpd_mp_name (
        name_variation
    );

