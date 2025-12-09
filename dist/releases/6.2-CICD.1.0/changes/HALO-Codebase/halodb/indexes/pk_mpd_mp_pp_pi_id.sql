-- liquibase formatted sql
-- changeset HALODB:1764329287693 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\pk_mpd_mp_pp_pi_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/pk_mpd_mp_pp_pi_id.sql:null:15f6bf67682364e7905b6be45069baf5f8c32dd6:create

create index halodb.pk_mpd_mp_pp_pi_id on
    halodb.mpd_mp_pp (
        mpd_pi_id
    );

