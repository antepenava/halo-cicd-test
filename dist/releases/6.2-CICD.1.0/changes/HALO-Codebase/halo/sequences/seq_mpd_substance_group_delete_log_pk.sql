-- liquibase formatted sql
-- changeset HALO:1764328949342 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_group_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_group_delete_log_pk.sql:null:cbd4ad1f17654e7800e62a71d04a73d30eb172e8:create

create sequence halo.seq_mpd_substance_group_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

