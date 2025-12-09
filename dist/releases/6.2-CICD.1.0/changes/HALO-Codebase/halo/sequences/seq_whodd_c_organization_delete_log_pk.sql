-- liquibase formatted sql
-- changeset HALO:1764328954722 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_whodd_c_organization_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_whodd_c_organization_delete_log_pk.sql:null:165acc2603926d02a0d84b679993cf157db7ea90:create

create sequence halo.seq_whodd_c_organization_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
cache 10000 noorder nocycle nokeep noscale global;

