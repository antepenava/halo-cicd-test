-- liquibase formatted sql
-- changeset HALODB:1764329235739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_entity_id.sql:null:d2ec8da13e0f0ba574c6ee2dd084356d2157f2b6:create

create index halodb.idx_mpd_sci_ing_grp_ing_entity_id on
    halodb.mpd_sci_ing_grp_ing (
        entity_id
    );

