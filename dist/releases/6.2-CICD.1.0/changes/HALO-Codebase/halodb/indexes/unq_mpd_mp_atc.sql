-- liquibase formatted sql
-- changeset HALODB:1764329288145 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_mp_atc.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_mp_atc.sql:null:e8ad0c54c824a4bc1aa3af3c838820b0996d0330:create

create unique index halodb.unq_mpd_mp_atc on
    halodb.mpd_mp_atc (
        mpd_mp_id,
        atc_code,
        entity_id
    );

