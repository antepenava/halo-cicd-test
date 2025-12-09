-- liquibase formatted sql
-- changeset HALO:1764328947673 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_pi_misspelling_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_pi_misspelling_delete_log_pk.sql:null:0ecf624ce325a5af2da257a1f030cad8d562f0e2:create

create sequence halo.seq_mpd_pi_misspelling_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

