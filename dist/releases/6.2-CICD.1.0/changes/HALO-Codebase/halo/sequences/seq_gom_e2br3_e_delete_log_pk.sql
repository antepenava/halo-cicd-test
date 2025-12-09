-- liquibase formatted sql
-- changeset HALO:1764328926974 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_e_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_e_delete_log_pk.sql:null:d8a5185e00fb22b94a3e5a7a54bf33cfaa34d9dc:create

create sequence halo.seq_gom_e2br3_e_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

