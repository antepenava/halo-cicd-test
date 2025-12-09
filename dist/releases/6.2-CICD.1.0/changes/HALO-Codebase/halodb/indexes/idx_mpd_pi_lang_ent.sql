-- liquibase formatted sql
-- changeset HALODB:1764329231681 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_lang_ent.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_lang_ent.sql:null:fcbef3b81ed594d063099a0c1a45134ae957c953:create

create index halodb.idx_mpd_pi_lang_ent on
    halodb.mpd_pi (
        language_code,
        entity_id
    );

