-- liquibase formatted sql
-- changeset HALODB:1764329092553 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mpd_sci_ing_grp_master_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mpd_sci_ing_grp_master_rev.sql:null:6651dda449852b4475fec7aede2cdafdc9b68179:create

create unique index halodb.ak_mpd_sci_ing_grp_master_rev on
    halodb.mpd_sci_ing_grp (
        master_id,
        revision,
        entity_id
    );

