-- liquibase formatted sql
-- changeset HALODB:1764329242354 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_parent_st_pharm_form_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_parent_st_pharm_form_id.sql:null:b8f2b354f88062b9715e155e713bc6ae70774bc7:create

create index halodb.idx_mpd_st_pharm_form_parent_st_pharm_form_id on
    halodb.mpd_st_pharm_form (
        parent_st_pharm_form_id
    );

