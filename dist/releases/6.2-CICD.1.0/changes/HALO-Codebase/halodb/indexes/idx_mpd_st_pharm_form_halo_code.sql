-- liquibase formatted sql
-- changeset HALODB:1764329242151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_halo_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_halo_code.sql:null:fd7cad883470f972e55b50c9979f6ef289c97665:create

create index halodb.idx_mpd_st_pharm_form_halo_code on
    halodb.mpd_st_pharm_form (
        halo_code
    );

