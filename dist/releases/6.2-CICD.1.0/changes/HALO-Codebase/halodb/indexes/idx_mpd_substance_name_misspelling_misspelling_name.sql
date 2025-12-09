-- liquibase formatted sql
-- changeset HALODB:1764329246261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_misspelling_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_misspelling_name.sql:null:56f1ad8d0435fb785ad4d5cf9484f7a037d53df7:create

create index halodb.idx_mpd_substance_name_misspelling_misspelling_name on
    halodb.mpd_substance_name_misspelling (
        misspelling_name
    );

