-- liquibase formatted sql
-- changeset HALO:1764328924802 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_dev_similar_incidents_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_dev_similar_incidents_delete_log_pk.sql:null:2ff7aa6fa2519d63b70ccfa79e72a0c3038edd92:create

create sequence halo.seq_gom_dev_similar_incidents_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

