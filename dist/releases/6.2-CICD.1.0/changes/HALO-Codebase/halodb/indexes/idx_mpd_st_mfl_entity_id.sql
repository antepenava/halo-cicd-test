-- liquibase formatted sql
-- changeset HALODB:1764329241598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_mfl_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_mfl_entity_id.sql:null:555a310dc26c140395e59929ae8c8f2cd1e99f96:create

create index halodb.idx_mpd_st_mfl_entity_id on
    halodb.mpd_st_mfl (
        entity_id
    );

