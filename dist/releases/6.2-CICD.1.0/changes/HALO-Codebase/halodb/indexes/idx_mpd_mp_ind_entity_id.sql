-- liquibase formatted sql
-- changeset HALODB:1764329223655 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_entity_id.sql:null:daeb9089dbc0d60c012217279eb6d195c17bfaae:create

create index halodb.idx_mpd_mp_ind_entity_id on
    halodb.mpd_mp_ind (
        entity_id
    );

