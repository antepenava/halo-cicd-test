-- liquibase formatted sql
-- changeset HALO:1764328924423 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_mfr_inv_code_choice_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_mfr_inv_code_choice_pk.sql:null:df0e9d62db8234374d9954b35562683ca8652bac:create

create sequence halo.seq_gom_dev_mfr_inv_code_choice_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

