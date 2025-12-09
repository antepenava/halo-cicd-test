-- liquibase formatted sql
-- changeset HALODB:1764329246594 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_standard_name_u.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_standard_name_u.sql:null:f598b5e45d6ee850de7be45a56aa2d0c3fba5e3d:create

create index halodb.idx_mpd_substance_name_misspelling_standard_name_u on
    halodb.mpd_substance_name_misspelling ( upper(standard_name) );

