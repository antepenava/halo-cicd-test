-- liquibase formatted sql
-- changeset HALODB:1764329234492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_sci_ing_grp_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_sci_ing_grp_id.sql:null:f51cc4f94a95ca8cb8c1ad3279709d643697d1d6:create

create index halodb.idx_mpd_pi_sci_ing_grp_id on
    halodb.mpd_pi (
        mpd_sci_ing_grp_id
    );

