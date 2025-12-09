-- liquibase formatted sql
-- changeset HALODB:1764329092495 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\ak_mpd_sci_ing_grp_ing_master_rev.sql
-- sqlcl_snapshot src/database/halodb/indexes/ak_mpd_sci_ing_grp_ing_master_rev.sql:null:2b217786708008d1b1a462f190f5039b9b91a351:create

create unique index halodb.ak_mpd_sci_ing_grp_ing_master_rev on
    halodb.mpd_sci_ing_grp_ing (
        master_id,
        revision,
        mpd_substance_id,
        entity_id
    );

