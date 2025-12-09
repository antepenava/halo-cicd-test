-- liquibase formatted sql
-- changeset HALO:1764328920863 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\sdb_icsr_data_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/sdb_icsr_data_seq.sql:null:b9c9b06498d426201dbbaee0b34979a2d593b3fc:create

create sequence halo.sdb_icsr_data_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

