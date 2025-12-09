-- liquibase formatted sql
-- changeset HALO:1764328948295 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_sp_link_mp_pp_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_sp_link_mp_pp_delete_log_pk.sql:null:682cedf95d5896ab4c2aa715cea3342b0af150fd:create

create sequence halo.seq_mpd_sp_link_mp_pp_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

