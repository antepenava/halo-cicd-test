-- liquibase formatted sql
-- changeset HALODB:1764329246526 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_misspelling_standard_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_misspelling_standard_name.sql:null:b502c0df564ec560e01f5b5e1b7fab6737e7a6e7:create

create index halodb.idx_mpd_substance_name_misspelling_standard_name on
    halodb.mpd_substance_name_misspelling (
        standard_name
    );

