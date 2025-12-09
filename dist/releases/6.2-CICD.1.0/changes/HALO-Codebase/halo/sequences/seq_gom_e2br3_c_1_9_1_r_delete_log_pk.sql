-- liquibase formatted sql
-- changeset HALO:1764328925810 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_e2br3_c_1_9_1_r_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_e2br3_c_1_9_1_r_delete_log_pk.sql:null:b0e67d86a3e94c2a4ab497898d069997b334e620:create

create sequence halo.seq_gom_e2br3_c_1_9_1_r_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

