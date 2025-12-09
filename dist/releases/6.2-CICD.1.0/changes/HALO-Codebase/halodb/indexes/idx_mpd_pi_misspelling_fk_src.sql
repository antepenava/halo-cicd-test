-- liquibase formatted sql
-- changeset HALODB:1764329233319 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_fk_src.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_fk_src.sql:null:87b5afa89ff5098412f228aed0b4bc73b4c4bf45:create

create index halodb.idx_mpd_pi_misspelling_fk_src on
    halodb.mpd_pi_misspelling (
        mpd_st_source_id
    );

