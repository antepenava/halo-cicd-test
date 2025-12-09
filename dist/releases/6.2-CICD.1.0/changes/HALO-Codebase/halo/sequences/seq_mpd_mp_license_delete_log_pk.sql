-- liquibase formatted sql
-- changeset HALO:1764328945826 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_license_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_license_delete_log_pk.sql:null:b709751cfa87e643f60cbb2c408bb6fcfcf96ead:create

create sequence halo.seq_mpd_mp_license_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

