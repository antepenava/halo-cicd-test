-- liquibase formatted sql
-- changeset HALO:1764328932570 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_user_mfa_otp_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_user_mfa_otp_pk.sql:null:481be2c8a39ef26a2338d03696e6f052c36e046f:create

create sequence halo.seq_gom_user_mfa_otp_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

