-- liquibase formatted sql
-- changeset HALO:1764328933602 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_halo_db_log.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_halo_db_log.sql:null:fce56303efa4b37ee0cc72f7fa39edaabf474db8:create

create sequence halo.seq_halo_db_log minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

