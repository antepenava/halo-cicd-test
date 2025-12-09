-- liquibase formatted sql
-- changeset HALO:1764328946626 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_ing_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_ing_delete_log_pk.sql:null:52429b70e98890d638f4a574b8d0da17ad552db5:create

create sequence halo.seq_mpd_mp_pp_ing_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

