-- liquibase formatted sql
-- changeset HALO:1764328920736 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\sdb_actions_data_seq.sql
-- sqlcl_snapshot src/database/halo/sequences/sdb_actions_data_seq.sql:null:b28186db74758d78d9a141c7bd1d0e64cfe6e49f:create

create sequence halo.sdb_actions_data_seq minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

