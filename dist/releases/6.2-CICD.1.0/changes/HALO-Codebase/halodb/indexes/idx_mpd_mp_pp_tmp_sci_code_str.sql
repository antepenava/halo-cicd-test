-- liquibase formatted sql
-- changeset HALODB:1764329228670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_tmp_sci_code_str.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_tmp_sci_code_str.sql:null:99c14df4065de541295aa86a49e624a7f1118b45:create

create index halodb.idx_mpd_mp_pp_tmp_sci_code_str on
    halodb.mpd_mp_pp (
        sci_code_str
    );

