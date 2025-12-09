-- liquibase formatted sql
-- changeset HALODB:1764329235226 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_delete_log_entity_id.sql:null:1d3d3e80f5f5b6d82f56acac9e929e0b7fa9fc4f:create

create index halodb.idx_mpd_sci_ing_grp_delete_log_entity_id on
    halodb.mpd_sci_ing_grp_delete_log (
        entity_id
    );

