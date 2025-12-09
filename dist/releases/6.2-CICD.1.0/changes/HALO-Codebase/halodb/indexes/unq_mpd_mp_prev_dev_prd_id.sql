-- liquibase formatted sql
-- changeset HALODB:1764329288378 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unq_mpd_mp_prev_dev_prd_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/unq_mpd_mp_prev_dev_prd_id.sql:null:1d491b27a93e2f9c651591ba387b92df5be6d09e:create

create unique index halodb.unq_mpd_mp_prev_dev_prd_id on
    halodb.mpd_mp_prev_dev_prd (
        mpd_mp_id,
        other_mpdid,
        entity_id
    );

