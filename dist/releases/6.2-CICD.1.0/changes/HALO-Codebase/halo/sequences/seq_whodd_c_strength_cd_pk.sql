-- liquibase formatted sql
-- changeset HALO:1764328955887 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_strength_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_strength_cd_pk.sql:null:13b116d429b05802ebf9443c4e8c8fcc0e6486c1:create

create sequence halo.seq_whodd_c_strength_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache
10000 order nocycle nokeep noscale global;

