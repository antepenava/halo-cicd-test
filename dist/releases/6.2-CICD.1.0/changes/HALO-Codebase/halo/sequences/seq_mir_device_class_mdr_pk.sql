-- liquibase formatted sql
-- changeset HALO:1764328940777 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_device_class_mdr_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_device_class_mdr_pk.sql:null:17a873059eb4ee1c4ec9891c8d8fa3d30c92a5f3:create

create sequence halo.seq_mir_device_class_mdr_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

