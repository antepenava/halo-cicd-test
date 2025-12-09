-- liquibase formatted sql
-- changeset HALODB:1764329240968 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_st_atc_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_st_atc_delete_log_entity_id.sql:null:ca93fad24ac3b8965c47028077cb26f69adda2ea:create

create index halodb.idx_mpd_st_atc_delete_log_entity_id on
    halodb.mpd_st_atc_delete_log (
        entity_id
    );

