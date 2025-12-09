-- liquibase formatted sql
-- changeset HALO:1764328949914 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mpd_substance_subid_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mpd_substance_subid_delete_log_pk.sql:null:b3594bb9dbfd29e90aabd252495609b186fd4070:create

create sequence halo.seq_mpd_substance_subid_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

