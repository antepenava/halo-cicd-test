-- liquibase formatted sql
-- changeset HALO:1764328922530 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_activity_reg_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_activity_reg_delete_log_pk.sql:null:59afb5a1047c794a6defa37226ee558b95ae5443:create

create sequence halo.seq_gom_activity_reg_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

