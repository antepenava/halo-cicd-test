-- liquibase formatted sql
-- changeset HALODB:1764329241884 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_pharm_form_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_pharm_form_delete_log_deleted_rowid.sql:null:1d9741e4f2b713a137922ecb8af1885cca9d15af:create

create index halodb.idx_mpd_st_pharm_form_delete_log_deleted_rowid on
    halodb.mpd_st_pharm_form_delete_log (
        deleted_rowid
    );

