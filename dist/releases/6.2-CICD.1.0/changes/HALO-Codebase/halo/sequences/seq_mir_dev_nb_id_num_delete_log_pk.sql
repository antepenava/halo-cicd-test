-- liquibase formatted sql
-- changeset HALO:1764328940336 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_mir_dev_nb_id_num_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_mir_dev_nb_id_num_delete_log_pk.sql:null:f77d0aa8177c7378e61adfc3a49a4f342ae03896:create

create sequence halo.seq_mir_dev_nb_id_num_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

