-- liquibase formatted sql
-- changeset HALO:1764328917045 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_multi_tenant_data_sharing_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_multi_tenant_data_sharing_seq.sql:null:2a6f70dcdebdc0d82c595982b0f765acb183d670:create

create sequence halo.gom_multi_tenant_data_sharing_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

