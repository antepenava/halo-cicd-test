-- liquibase formatted sql
-- changeset HALO:1764328912258 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\argus_x_gom_regreq_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/argus_x_gom_regreq_seq.sql:null:e58d5efb4617c980ae96f63ae4ad7f40a2568f4c:create

create sequence halo.argus_x_gom_regreq_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

