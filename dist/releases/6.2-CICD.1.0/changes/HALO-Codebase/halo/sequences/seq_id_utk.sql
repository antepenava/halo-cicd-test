-- liquibase formatted sql
-- changeset HALO:1764328933715 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_id_utk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_id_utk.sql:null:e70e7c6595ee35f85976e15016b85bf280e7a52a:create

create sequence halo.seq_id_utk minvalue 1 maxvalue 99999999 increment by 1 /* start with n */ nocache noorder nocycle nokeep noscale
global;

