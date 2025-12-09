-- liquibase formatted sql
-- changeset HALO:1764328940472 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_ukab_cert_num_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_ukab_cert_num_pk.sql:null:14a51c9e92c55637870cd149140d5df4038fb66b:create

create sequence halo.seq_mir_dev_ukab_cert_num_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep noscale global;

