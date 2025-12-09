-- liquibase formatted sql
-- changeset HALO:1764328929139 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_metadata_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_metadata_temp_audit_pk.sql:null:821920bc0ff80d5f9a5c5798b14ffc42ef15cd7b:create

create sequence halo.seq_gom_lv_metadata_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

