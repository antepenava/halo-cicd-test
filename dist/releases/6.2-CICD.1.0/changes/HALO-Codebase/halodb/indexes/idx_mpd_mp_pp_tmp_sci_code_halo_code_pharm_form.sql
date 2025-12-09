-- liquibase formatted sql
-- changeset HALODB:1764329228626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_sci_code_halo_code_pharm_form.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_sci_code_halo_code_pharm_form.sql:null:0eb18f8c4a0f527268784b414aafe31cad2b23b8:create

create index halodb.idx_mpd_mp_pp_tmp_sci_code_halo_code_pharm_form on
    halodb.mpd_mp_pp (
        halo_code_pharm_form
    );

