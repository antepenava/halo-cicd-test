-- liquibase formatted sql
-- changeset HALO:1764328953141 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_atc_cd_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_atc_cd_pk.sql:null:61301492b828e782648a92441ef6493cc1589726:create

create sequence halo.seq_whodd_c_atc_cd_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ cache 10000
order nocycle nokeep noscale global;

