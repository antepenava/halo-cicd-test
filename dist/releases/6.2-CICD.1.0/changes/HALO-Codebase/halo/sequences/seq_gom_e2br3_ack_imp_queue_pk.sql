-- liquibase formatted sql
-- changeset HALO:1764328925411 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_ack_imp_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_ack_imp_queue_pk.sql:null:d56a2d05f065fc0e468929d538bd1ef56c2b89f1:create

create sequence halo.seq_gom_e2br3_ack_imp_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

