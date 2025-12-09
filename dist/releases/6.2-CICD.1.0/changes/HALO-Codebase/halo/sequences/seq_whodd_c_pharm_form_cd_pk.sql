-- liquibase formatted sql
-- changeset HALO:1764328954853 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharm_form_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharm_form_cd_pk.sql:null:78d3ee232373635b2c44378ac2465ecc693b9572:create

create sequence halo.seq_whodd_c_pharm_form_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

