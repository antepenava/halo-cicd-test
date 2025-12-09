-- liquibase formatted sql
-- changeset HALODB:1764329227530 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_mpd_mp_id_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_mpd_mp_id_fk.sql:null:211e2d8a2ee303ab34fe33edd73a7359eb4c5550:create

create index halodb.idx_mpd_mp_pp_mpd_mp_id_fk on
    halodb.mpd_mp_pp (
        mpd_mp_id
    );

