-- liquibase formatted sql
-- changeset HALO:1764328924547 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_mfr_inv_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_mfr_inv_pk.sql:null:37c80dc46f6a8b808ebd8d50646a5cb9d4e0d768:create

create sequence halo.seq_gom_dev_mfr_inv_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

