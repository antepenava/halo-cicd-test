-- liquibase formatted sql
-- changeset HALODB:1764329242898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_source_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_source_entity_id.sql:null:d73f22069c5ba185aec9a382de41c06965421877:create

create index halodb.idx_mpd_st_source_entity_id on
    halodb.mpd_st_source (
        entity_id
    );

