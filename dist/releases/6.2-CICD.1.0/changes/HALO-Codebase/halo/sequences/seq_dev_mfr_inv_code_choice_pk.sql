-- liquibase formatted sql
-- changeset HALO:1764328921562 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_dev_mfr_inv_code_choice_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_dev_mfr_inv_code_choice_pk.sql:null:3172cb9f6b16eb4f78a77a3d5ec65b63cad01d11:create

create sequence halo.seq_dev_mfr_inv_code_choice_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

