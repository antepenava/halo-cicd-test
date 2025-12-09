-- liquibase formatted sql
-- changeset HALODB:1764329245581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_delete_log_entity_id.sql:null:5d6f15e8310d2057a508bdc7ea46273adfd479aa:create

create index halodb.idx_mpd_substance_name_delete_log_entity_id on
    halodb.mpd_substance_name_delete_log (
        entity_id
    );

