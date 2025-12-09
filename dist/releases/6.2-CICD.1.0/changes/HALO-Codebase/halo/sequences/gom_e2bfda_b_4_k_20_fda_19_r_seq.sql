-- liquibase formatted sql
-- changeset HALO:1764328914167 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2bfda_b_4_k_20_fda_19_r_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2bfda_b_4_k_20_fda_19_r_seq.sql:null:a116115cd35af0e5aa09ddce80b70869ba1767fb:create

create sequence halo.gom_e2bfda_b_4_k_20_fda_19_r_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache noorder nocycle nokeep noscale global;

