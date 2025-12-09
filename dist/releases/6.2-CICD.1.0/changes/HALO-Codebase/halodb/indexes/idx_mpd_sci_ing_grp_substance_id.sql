-- liquibase formatted sql
-- changeset HALODB:1764329236311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_substance_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_substance_id.sql:null:1204b35528420156cb4e3db03095f90f4eb49ac0:create

create index halodb.idx_mpd_sci_ing_grp_substance_id on
    halodb.mpd_sci_ing_grp_ing (
        mpd_substance_id
    );

