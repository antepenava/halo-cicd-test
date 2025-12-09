-- liquibase formatted sql
-- changeset HALODB:1764329221030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_message_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_message_last_modified_date.sql:null:48c454e615c1a120da6d95deb0c63b4d19880be0:create

create index halodb.idx_mpd_message_last_modified_date on
    halodb.mpd_message (
        last_modified_date
    );

