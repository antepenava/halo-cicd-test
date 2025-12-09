-- liquibase formatted sql
-- changeset HALODB:1764329236380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_delete_log_deleted_by.sql:null:c474d9fac1cd92f05a4061b57593dd13f1ca1a2d:create

create index halodb.idx_mpd_sp_delete_log_deleted_by on
    halodb.mpd_sp_delete_log (
        deleted_by
    );

