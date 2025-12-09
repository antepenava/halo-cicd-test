-- liquibase formatted sql
-- changeset HALODB:1764329248063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_suppress_coding_flag.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_suppress_coding_flag.sql:null:dc72ba2acdf03264311d15432e6ed2b3e7b1a35a:create

create index halodb.idx_mpd_substance_suppress_coding_flag on
    halodb.mpd_substance (
        suppress_coding_flag
    );

