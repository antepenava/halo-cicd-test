-- liquibase formatted sql
-- changeset HALO:1764328947065 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_prev_dev_prd_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_prev_dev_prd_delete_log_pk.sql:null:0e23c9bef185b117e27d2cf7e19645ebac818a09:create

create sequence halo.seq_mpd_mp_prev_dev_prd_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

