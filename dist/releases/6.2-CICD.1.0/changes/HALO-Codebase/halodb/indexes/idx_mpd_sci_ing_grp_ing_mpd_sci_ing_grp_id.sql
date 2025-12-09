-- liquibase formatted sql
-- changeset HALODB:1764329235927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_id.sql:null:79ff1d1e52003e1222d96059b758552c894c0912:create

create index halodb.idx_mpd_sci_ing_grp_ing_mpd_sci_ing_grp_id on
    halodb.mpd_sci_ing_grp_ing (
        mpd_sci_ing_grp_id
    );

