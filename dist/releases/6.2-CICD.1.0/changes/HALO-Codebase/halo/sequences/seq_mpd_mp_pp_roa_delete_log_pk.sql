-- liquibase formatted sql
-- changeset HALO:1764328946939 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_roa_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_roa_delete_log_pk.sql:null:176e0de946ba8eb3befc5ef4e189604797b2d1e3:create

create sequence halo.seq_mpd_mp_pp_roa_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

