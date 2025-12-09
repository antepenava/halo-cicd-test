-- liquibase formatted sql
-- changeset HALODB:1764329245748 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_last_modified_date.sql:null:f2f54bc6e2c144c35145c727119ebeef692a2abb:create

create index halodb.idx_mpd_substance_name_last_modified_date on
    halodb.mpd_substance_name (
        last_modified_date
    );

