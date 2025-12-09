-- liquibase formatted sql
-- changeset HALODB:1764329229438 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_prev_dev_prd_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_prev_dev_prd_entity_id.sql:null:f0fc821276c56158c7b7a1241eacfc616cc9d51e:create

create index halodb.idx_mpd_mp_prev_dev_prd_entity_id on
    halodb.mpd_mp_prev_dev_prd (
        entity_id
    );

