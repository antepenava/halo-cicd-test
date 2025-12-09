-- liquibase formatted sql
-- changeset HALO:1764328948873 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_mfl_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_mfl_delete_log_pk.sql:null:13df0b662078d4e146f30b74914a18cbe5c5ee49:create

create sequence halo.seq_mpd_st_mfl_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

