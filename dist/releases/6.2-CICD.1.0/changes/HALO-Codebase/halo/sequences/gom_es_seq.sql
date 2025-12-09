-- liquibase formatted sql
-- changeset HALO:1764328916090 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\gom_es_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/gom_es_seq.sql:null:1d840548ae9313190b9bb4086144523873ef3a2b:create

create sequence halo.gom_es_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder nocycle
nokeep noscale global;

