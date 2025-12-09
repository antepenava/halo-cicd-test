-- liquibase formatted sql
-- changeset HALO:1764328946565 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_delete_log_pk.sql:null:3f902d173cb05bd2a6365a3b0dda0a4c34f0cca1:create

create sequence halo.seq_mpd_mp_pp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

