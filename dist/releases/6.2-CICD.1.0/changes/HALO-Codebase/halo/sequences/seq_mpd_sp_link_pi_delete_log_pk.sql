-- liquibase formatted sql
-- changeset HALO:1764328948412 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_link_pi_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_link_pi_delete_log_pk.sql:null:9fadbc3a2532867ed44917e4ea9dbc402de0c515:create

create sequence halo.seq_mpd_sp_link_pi_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

