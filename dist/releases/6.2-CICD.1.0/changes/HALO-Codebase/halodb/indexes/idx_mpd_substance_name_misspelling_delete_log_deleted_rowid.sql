-- liquibase formatted sql
-- changeset HALODB:1764329245870 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_delete_log_deleted_rowid.sql:null:bea7b5e615c05a448586f4da5e852e13e3b66235:create

create index halodb.idx_mpd_substance_name_misspelling_delete_log_deleted_rowid on
    halodb.mpd_substance_name_misspelling_delete_log (
        deleted_rowid
    );

