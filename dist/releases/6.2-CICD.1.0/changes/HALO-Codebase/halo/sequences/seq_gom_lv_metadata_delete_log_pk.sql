-- liquibase formatted sql
-- changeset HALO:1764328928977 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_metadata_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_metadata_delete_log_pk.sql:null:3878c9cfe92682ac538527281dcc504c092b812d:create

create sequence halo.seq_gom_lv_metadata_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

