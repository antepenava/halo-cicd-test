-- liquibase formatted sql
-- changeset HALO:1764328948234 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_ing_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_ing_pk.sql:null:d5bba8c9d67ad40880a5ed6fb1a05ebcc713657c:create

create sequence halo.seq_mpd_sp_ing_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

