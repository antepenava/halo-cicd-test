-- liquibase formatted sql
-- changeset HALO:1764328951623 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_drug_dict_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_drug_dict_cd_pk.sql:null:a38a030d805ee5627428319cc9c4f82ddab4239b:create

create sequence halo.seq_whodd_b_drug_dict_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

