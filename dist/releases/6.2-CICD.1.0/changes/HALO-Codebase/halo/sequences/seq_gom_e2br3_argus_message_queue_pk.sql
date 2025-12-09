-- liquibase formatted sql
-- changeset HALO:1764328925609 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_argus_message_queue_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_argus_message_queue_pk.sql:null:d1b71db0f80e4546210bcc8911100e716efc2002:create

create sequence halo.seq_gom_e2br3_argus_message_queue_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

