-- liquibase formatted sql
-- changeset HALO:1764328948177 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_ing_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_ing_delete_log_pk.sql:null:9a78467a88469d7d1336a788b8efe0af5d2535d9:create

create sequence halo.seq_mpd_sp_ing_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

