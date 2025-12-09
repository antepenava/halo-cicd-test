-- liquibase formatted sql
-- changeset HALODB:1764329231494 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_inspecific_term_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_inspecific_term_entity_id.sql:null:aa86b372eac69438866bab0fa1b8857087f85d9e:create

create index halodb.idx_mpd_pi_inspecific_term_entity_id on
    halodb.mpd_pi_inspecific_term (
        entity_id
    );

