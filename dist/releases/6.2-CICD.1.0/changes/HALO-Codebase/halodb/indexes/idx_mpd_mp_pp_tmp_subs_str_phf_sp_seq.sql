-- liquibase formatted sql
-- changeset HALODB:1764329229016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_subs_str_phf_sp_seq.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_subs_str_phf_sp_seq.sql:null:04eb8ef42f461f37f3f6f6feab923923946cdd0d:create

create index halodb.idx_mpd_mp_pp_tmp_subs_str_phf_sp_seq on
    halodb.mpd_mp_pp (
        mpd_sp_subs_str_phf_sp_seq
    );

