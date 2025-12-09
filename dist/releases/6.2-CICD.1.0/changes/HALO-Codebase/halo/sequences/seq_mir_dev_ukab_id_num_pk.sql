-- liquibase formatted sql
-- changeset HALO:1764328940529 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_ukab_id_num_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_ukab_id_num_pk.sql:null:02828acd66ade82f9b230b305bd88791e918f10f:create

create sequence halo.seq_mir_dev_ukab_id_num_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
20 noorder nocycle nokeep noscale global;

