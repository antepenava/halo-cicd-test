-- liquibase formatted sql
-- changeset HALODB:1764329217769 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mp_name_source.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mp_name_source.sql:null:f2f6ec02af93a15650b2ad4114d7ba172d9d8223:create

create index halodb.idx_mp_name_source on
    halodb.mpd_mp_name (
        mpd_st_source_id
    );

