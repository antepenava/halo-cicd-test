-- liquibase formatted sql
-- changeset HALO:1764328925543 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_argus_icsr_transfer_log_table_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_argus_icsr_transfer_log_table_pk.sql:null:26a37a08e7e96bd3a0d4d38af25182e79b524228:create

create sequence halo.seq_gom_e2br3_argus_icsr_transfer_log_table_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

