-- liquibase formatted sql
-- changeset HALO:1764328948758 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_atc_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_atc_delete_log_pk.sql:null:6bf730d5d2c36796188c83dbda282c0870ebbc1d:create

create sequence halo.seq_mpd_st_atc_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

