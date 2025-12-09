-- liquibase formatted sql
-- changeset HALO:1764328947394 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_link_device_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_link_device_delete_log_pk.sql:null:51341a0d54b687d9a2b5923d1606f9851d4fc663:create

create sequence halo.seq_mpd_pi_link_device_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

