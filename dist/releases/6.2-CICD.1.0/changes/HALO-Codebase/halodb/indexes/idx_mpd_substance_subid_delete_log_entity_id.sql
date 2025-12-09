-- liquibase formatted sql
-- changeset HALODB:1764329247416 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_subid_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_subid_delete_log_entity_id.sql:null:35a213d2841590581ec231b36865ca2720a939f4:create

create index halodb.idx_mpd_substance_subid_delete_log_entity_id on
    halodb.mpd_substance_subid_delete_log (
        entity_id
    );

