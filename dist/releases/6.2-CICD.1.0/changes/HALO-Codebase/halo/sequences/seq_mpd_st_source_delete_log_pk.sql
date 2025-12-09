-- liquibase formatted sql
-- changeset HALO:1764328949108 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_st_source_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_st_source_delete_log_pk.sql:null:7b7a57f85f16b9d095d4f7245fbc55dbb55f563f:create

create sequence halo.seq_mpd_st_source_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

