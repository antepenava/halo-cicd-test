-- liquibase formatted sql
-- changeset HALO:1764328914230 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_e2bfda_b_4_k_20_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_e2bfda_b_4_k_20_seq.sql:null:f0113d19468dcf0a74a7a312a8e8897dab8dae12:create

create sequence halo.gom_e2bfda_b_4_k_20_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
noorder nocycle nokeep noscale global;

