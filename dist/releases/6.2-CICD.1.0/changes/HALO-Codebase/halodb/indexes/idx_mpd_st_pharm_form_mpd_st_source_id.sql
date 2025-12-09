-- liquibase formatted sql
-- changeset HALODB:1764329242249 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_mpd_st_source_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_mpd_st_source_id.sql:null:3ae13e80aefc9c9481b25840c628e05350fff39c:create

create index halodb.idx_mpd_st_pharm_form_mpd_st_source_id on
    halodb.mpd_st_pharm_form (
        mpd_st_source_id
    );

