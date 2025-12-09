-- liquibase formatted sql
-- changeset HALODB:1764329224493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_license_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_license_source_id.sql:null:baa19747208f513f9da793f22232956716c919b6:create

create index halodb.idx_mpd_mp_license_source_id on
    halodb.mpd_mp_license (
        mpd_st_source_id
    );

