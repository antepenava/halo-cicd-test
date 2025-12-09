-- liquibase formatted sql
-- changeset HALO:1764328929503 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_master_action_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_master_action_pk.sql:null:ecd6a2c556a7949b8ef7a0218b213daaa37d025f:create

create sequence halo.seq_gom_master_action_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

