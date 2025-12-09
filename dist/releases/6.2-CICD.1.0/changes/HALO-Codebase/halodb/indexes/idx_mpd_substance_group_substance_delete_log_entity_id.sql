-- liquibase formatted sql
-- changeset HALODB:1764329244876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_group_substance_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_group_substance_delete_log_entity_id.sql:null:7ab254c3bf20365e0c2a7cd3b446cd14e570a73c:create

create index halodb.idx_mpd_substance_group_substance_delete_log_entity_id on
    halodb.mpd_substance_group_substance_delete_log (
        entity_id
    );

