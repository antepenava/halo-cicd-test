-- liquibase formatted sql
-- changeset HALODB:1764329243082 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_name.sql:null:37acb4a6f75e95055604efdb72a5ad69a63f10cd:create

create index halodb.idx_mpd_st_source_name on
    halodb.mpd_st_source (
        source_name
    );

