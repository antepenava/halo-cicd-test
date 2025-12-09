-- liquibase formatted sql
-- changeset HALODB:1764329233447 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_name.sql:null:a13f6343ec967de429aa81a72cccebc6e3117977:create

create index halodb.idx_mpd_pi_misspelling_name on
    halodb.mpd_pi_misspelling (
        misspelling_name
    );

