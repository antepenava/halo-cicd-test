-- liquibase formatted sql
-- changeset HALO:1764328934829 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mart_actvy_log.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mart_actvy_log.sql:null:6254a4142fadd309dc64d481e805db16bc0a7957:create

create sequence halo.seq_mart_actvy_log minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache noorder
nocycle nokeep noscale global;

