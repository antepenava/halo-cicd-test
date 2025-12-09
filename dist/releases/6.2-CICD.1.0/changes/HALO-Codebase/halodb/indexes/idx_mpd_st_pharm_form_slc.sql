-- liquibase formatted sql
-- changeset HALODB:1764329242398 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_slc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_slc.sql:null:34bfd01fa373cfb3094fdae342f06471d0c75386:create

create index halodb.idx_mpd_st_pharm_form_slc on
    halodb.mpd_st_pharm_form (
        sender_local_code
    );

