-- liquibase formatted sql
-- changeset HALO:1764328946754 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_mp_pp_phpid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_mp_pp_phpid_delete_log_pk.sql:null:c93a76ffb73310e8cc350fe712a462981203bc36:create

create sequence halo.seq_mpd_mp_pp_phpid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

