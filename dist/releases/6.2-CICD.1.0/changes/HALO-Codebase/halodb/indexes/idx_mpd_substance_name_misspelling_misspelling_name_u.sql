-- liquibase formatted sql
-- changeset HALODB:1764329246327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_misspelling_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_misspelling_name_u.sql:null:9d3912bded796f6f73dd65b602d8f03ba67b1696:create

create index halodb.idx_mpd_substance_name_misspelling_misspelling_name_u on
    halodb.mpd_substance_name_misspelling ( upper(misspelling_name) );

