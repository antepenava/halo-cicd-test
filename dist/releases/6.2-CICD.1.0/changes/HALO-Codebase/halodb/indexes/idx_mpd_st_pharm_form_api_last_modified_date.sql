-- liquibase formatted sql
-- changeset HALODB:1764329241747 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_api_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_api_last_modified_date.sql:null:814e5960267e02cc207314d0e6c68d22dd2750d5:create

create index halodb.idx_mpd_st_pharm_form_api_last_modified_date on
    halodb.mpd_st_pharm_form (
        api_last_modified_date
    );

