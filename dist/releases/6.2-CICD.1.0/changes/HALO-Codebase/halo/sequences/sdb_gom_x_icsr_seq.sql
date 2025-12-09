-- liquibase formatted sql
-- changeset HALO:1764328920802 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\sdb_gom_x_icsr_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/sdb_gom_x_icsr_seq.sql:null:272f0a9b574417c54ce37918657ba8c1dfeb8794:create

create sequence halo.sdb_gom_x_icsr_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

