-- liquibase formatted sql
-- changeset HALODB:1764329245037 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_last_modified_date.sql:null:c1682575fe911d95e3af727fce9cb6ff5fbe4230:create

create index halodb.idx_mpd_substance_group_substance_last_modified_date on
    halodb.mpd_substance_group_substance (
        last_modified_date
    );

