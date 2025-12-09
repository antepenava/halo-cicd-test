-- liquibase formatted sql
-- changeset HALODB:1764329235607 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sci_ing_grp_ing_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sci_ing_grp_ing_delete_log_entity_id.sql:null:658beb637c88edf2e39b1544cec466fe90c36b13:create

create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_entity_id on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        entity_id
    );

