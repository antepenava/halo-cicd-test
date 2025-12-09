-- liquibase formatted sql
-- changeset HALO:1764328929335 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_temp_audit_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_temp_audit_pk.sql:null:02d7ceda1255d03bff43191c5212d5ecba67737b:create

create sequence halo.seq_gom_lv_temp_audit_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

