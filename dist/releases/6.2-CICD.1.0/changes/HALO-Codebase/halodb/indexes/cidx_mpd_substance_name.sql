-- liquibase formatted sql
-- changeset HALODB:1764329094398 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_mpd_substance_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_mpd_substance_name.sql:null:ffd329108d545b7d80dd3b5f689bf0af86d58005:create

create index halodb.cidx_mpd_substance_name on
    halodb.mpd_substance_name (
        substance_name
    )
        indextype is ctxsys.context;

