-- liquibase formatted sql
-- changeset HALODB:1764329242771 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_delete_log_entity_id.sql:null:20d076645e655574fcfdec009b0ce32007bc9216:create

create index halodb.idx_mpd_st_source_delete_log_entity_id on
    halodb.mpd_st_source_delete_log (
        entity_id
    );

