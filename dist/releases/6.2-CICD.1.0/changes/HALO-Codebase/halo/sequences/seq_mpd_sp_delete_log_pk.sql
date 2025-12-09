-- liquibase formatted sql
-- changeset HALO:1764328948078 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_delete_log_pk.sql:null:0694fec0fa1e90c4fd8dc1aac8227dfa051f22b9:create

create sequence halo.seq_mpd_sp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

