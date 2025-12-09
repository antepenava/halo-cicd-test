-- liquibase formatted sql
-- changeset HALO:1764328940197 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_nb_cert_num_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_nb_cert_num_delete_log_pk.sql:null:5aed4303e64f90d2bfb3bfd506ba1d504228ee6e:create

create sequence halo.seq_mir_dev_nb_cert_num_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

