-- liquibase formatted sql
-- changeset HALODB:1764329242198 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_last_modified_date.sql:null:98069869b1d985103c398014d739a3e730a75945:create

create index halodb.idx_mpd_st_pharm_form_last_modified_date on
    halodb.mpd_st_pharm_form (
        last_modified_date
    );

