-- liquibase formatted sql
-- changeset HALO:1764328926061 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_delete_log_pk.sql:null:a7fdefb30742bd3867514b9a7f1a93d26b30087a:create

create sequence halo.seq_gom_e2br3_c_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

