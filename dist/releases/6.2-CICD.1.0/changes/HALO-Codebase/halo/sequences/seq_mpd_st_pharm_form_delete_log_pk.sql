-- liquibase formatted sql
-- changeset HALO:1764328948994 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_pharm_form_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_pharm_form_delete_log_pk.sql:null:cf09eb73c23a982fc5b5ca068126b07eb4d0586c:create

create sequence halo.seq_mpd_st_pharm_form_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

