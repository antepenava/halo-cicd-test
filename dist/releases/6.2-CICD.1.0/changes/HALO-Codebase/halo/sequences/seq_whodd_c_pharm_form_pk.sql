-- liquibase formatted sql
-- changeset HALO:1764328954983 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_pharm_form_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_pharm_form_pk.sql:null:d31e7f31068caa66b998244dc3bfd9f546d0fef3:create

create sequence halo.seq_whodd_c_pharm_form_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

