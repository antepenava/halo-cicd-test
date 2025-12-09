-- liquibase formatted sql
-- changeset HALODB:1764329229918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mpd_sci_ing_grp_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mpd_sci_ing_grp_pi_id.sql:null:b6aa71c41ba12a7539918138b6af35eea144f333:create

create index halodb.idx_mpd_mpd_sci_ing_grp_pi_id on
    halodb.mpd_sci_ing_grp (
        mpd_pi_id
    );

