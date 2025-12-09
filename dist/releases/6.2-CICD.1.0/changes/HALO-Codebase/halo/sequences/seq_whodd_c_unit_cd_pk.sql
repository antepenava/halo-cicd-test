-- liquibase formatted sql
-- changeset HALO:1764328956610 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_unit_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_unit_cd_pk.sql:null:a0b93c78d10006e9ba346cdd0967effd4c00885b:create

create sequence halo.seq_whodd_c_unit_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

