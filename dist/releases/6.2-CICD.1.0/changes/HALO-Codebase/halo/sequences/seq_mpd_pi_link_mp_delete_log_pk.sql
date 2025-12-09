-- liquibase formatted sql
-- changeset HALO:1764328947540 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_link_mp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_link_mp_delete_log_pk.sql:null:c355e82fbf1d5ce05463e3566bd1184c53fa3e51:create

create sequence halo.seq_mpd_pi_link_mp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

