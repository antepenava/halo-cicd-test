-- liquibase formatted sql
-- changeset HALO:1764328951265 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_b_atc_text_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_b_atc_text_cd_pk.sql:null:5ac286c2196c72062d1db4f4752e5c3571b35f60:create

create sequence halo.seq_whodd_b_atc_text_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

