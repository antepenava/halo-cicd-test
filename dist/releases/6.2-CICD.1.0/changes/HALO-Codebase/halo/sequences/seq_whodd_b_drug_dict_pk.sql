-- liquibase formatted sql
-- changeset HALO:1764328951738 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_drug_dict_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_drug_dict_pk.sql:null:9cc395d568334ffd843a179f7b621bcf5982ba0a:create

create sequence halo.seq_whodd_b_drug_dict_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

