-- liquibase formatted sql
-- changeset HALO:1764328941061 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_info_gmdn_cts_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_info_gmdn_cts_pk.sql:null:f3b9453a09104fc660d5934b587e8f3f7fd1df3f:create

create sequence halo.seq_mir_device_info_gmdn_cts_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

