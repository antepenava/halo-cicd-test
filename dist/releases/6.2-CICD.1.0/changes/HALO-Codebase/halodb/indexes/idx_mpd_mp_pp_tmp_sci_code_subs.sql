-- liquibase formatted sql
-- changeset HALODB:1764329228715 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_sci_code_subs.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_sci_code_subs.sql:null:d156065858f183bf674d83b84596c6a7ae889dc0:create

create index halodb.idx_mpd_mp_pp_tmp_sci_code_subs on
    halodb.mpd_mp_pp (
        sci_code_subs
    );

