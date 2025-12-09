-- liquibase formatted sql
-- changeset HALODB:1764329243900 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_api_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_api_last_modified_date.sql:null:033412a7076727b8a138ba79e48edacfd2b3da62:create

create index halodb.idx_mpd_substance_api_last_modified_date on
    halodb.mpd_substance (
        api_last_modified_date
    );

