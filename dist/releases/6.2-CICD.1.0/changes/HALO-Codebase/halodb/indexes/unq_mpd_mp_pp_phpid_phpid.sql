-- liquibase formatted sql
-- changeset HALODB:1764329288316 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_mp_pp_phpid_phpid.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_mp_pp_phpid_phpid.sql:null:bab67d3514eedea5b0eea8eeb17c16cdcd5482a1:create

create unique index halodb.unq_mpd_mp_pp_phpid_phpid on
    halodb.mpd_mp_pp_phpid (
        mpd_mp_pp_id,
        public_phpid,
        mpd_st_source_id,
        entity_id
    );

