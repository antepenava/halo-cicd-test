-- liquibase formatted sql
-- changeset HALODB:1764329233256 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_misspelling_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_misspelling_entity_id.sql:null:1db9411d62b70a4e874d7f385b47337c1f7576e8:create

create index halodb.idx_mpd_pi_misspelling_entity_id on
    halodb.mpd_pi_misspelling (
        entity_id
    );

