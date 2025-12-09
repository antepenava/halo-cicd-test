-- liquibase formatted sql
-- changeset HALO:1764328946309 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_package_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_package_delete_log_pk.sql:null:c91a612455fffcbb55311f030e83aa93d243b585:create

create sequence halo.seq_mpd_mp_package_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

