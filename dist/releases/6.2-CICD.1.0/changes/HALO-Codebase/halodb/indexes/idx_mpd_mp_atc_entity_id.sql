-- liquibase formatted sql
-- changeset HALODB:1764329222049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_entity_id.sql:null:2034e9c23f572c7ac2e1abf34b2449a133a6d553:create

create index halodb.idx_mpd_mp_atc_entity_id on
    halodb.mpd_mp_atc (
        entity_id
    );

