-- liquibase formatted sql
-- changeset HALO:1764328929220 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_restore_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_restore_pk.sql:null:f095912c8d45be9fa2f2a300712161e3d9d2b07e:create

create sequence halo.seq_gom_lv_restore_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

