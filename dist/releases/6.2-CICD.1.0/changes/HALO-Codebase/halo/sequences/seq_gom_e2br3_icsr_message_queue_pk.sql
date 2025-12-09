-- liquibase formatted sql
-- changeset HALO:1764328928077 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_icsr_message_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_icsr_message_queue_pk.sql:null:fff3e97d1eac745ef8fb766c6cf8ae636d620184:create

create sequence halo.seq_gom_e2br3_icsr_message_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

