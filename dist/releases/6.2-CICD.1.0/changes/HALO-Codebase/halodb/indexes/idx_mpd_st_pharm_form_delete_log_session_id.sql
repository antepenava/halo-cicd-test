-- liquibase formatted sql
-- changeset HALODB:1764329242038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_delete_log_session_id.sql:null:c969a4929b2b699b497fe6a12dc222c8b15e6b55:create

create index halodb.idx_mpd_st_pharm_form_delete_log_session_id on
    halodb.mpd_st_pharm_form_delete_log (
        session_id
    );

