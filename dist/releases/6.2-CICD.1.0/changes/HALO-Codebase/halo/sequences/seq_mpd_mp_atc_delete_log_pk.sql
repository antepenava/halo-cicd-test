-- liquibase formatted sql
-- changeset HALO:1764328945243 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_atc_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_atc_delete_log_pk.sql:null:06a506b9993dc91f5e072d0e498b5231c5547805:create

create sequence halo.seq_mpd_mp_atc_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

