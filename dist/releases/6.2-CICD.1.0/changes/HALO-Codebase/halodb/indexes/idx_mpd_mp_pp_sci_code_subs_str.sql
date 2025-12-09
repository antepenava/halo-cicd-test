-- liquibase formatted sql
-- changeset HALODB:1764329228327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_sci_code_subs_str.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_sci_code_subs_str.sql:null:f25f4c97dcf44acbce29e0d3469920e1005f7f04:create

create index halodb.idx_mpd_mp_pp_sci_code_subs_str on
    halodb.mpd_mp_pp ( sci_code_subs
                       || ';' || sci_code_str );

