-- liquibase formatted sql
-- changeset HALODB:1764329221639 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_result_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_result_last_modified_date.sql:null:7a83463fb6cf89e55abbbf71e4a2d87fe7ac849a:create

create index halodb.idx_mpd_message_result_last_modified_date on
    halodb.mpd_message_result (
        last_modified_date
    );

