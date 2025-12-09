-- liquibase formatted sql
-- changeset HALODB:1764329235350 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_entity_id.sql:null:8a6537423a97c23ae5b7c3b5c8de3d7f7c55c53d:create

create index halodb.idx_mpd_sci_ing_grp_entity_id on
    halodb.mpd_sci_ing_grp (
        entity_id
    );

