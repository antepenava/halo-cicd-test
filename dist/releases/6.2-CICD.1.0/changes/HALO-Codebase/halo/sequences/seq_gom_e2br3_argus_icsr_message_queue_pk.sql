-- liquibase formatted sql
-- changeset HALO:1764328925477 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_argus_icsr_message_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_argus_icsr_message_queue_pk.sql:null:fb36185eee77b3691186cd3ae2f74b1515bc8b38:create

create sequence halo.seq_gom_e2br3_argus_icsr_message_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

