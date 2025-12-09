-- liquibase formatted sql
-- changeset HALODB:1764329244588 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_delete_log_entity_id.sql:null:0fb6388072135f12aa002f468c0b0a01883eaa13:create

create index halodb.idx_mpd_substance_group_delete_log_entity_id on
    halodb.mpd_substance_group_delete_log (
        entity_id
    );

