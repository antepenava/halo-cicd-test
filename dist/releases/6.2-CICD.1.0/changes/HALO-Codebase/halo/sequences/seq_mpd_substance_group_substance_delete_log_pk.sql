-- liquibase formatted sql
-- changeset HALO:1764328949459 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_group_substance_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_group_substance_delete_log_pk.sql:null:37679faaa5cfeee6b2ab8b5fe25ef9ba55f9f169:create

create sequence halo.seq_mpd_substance_group_substance_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

