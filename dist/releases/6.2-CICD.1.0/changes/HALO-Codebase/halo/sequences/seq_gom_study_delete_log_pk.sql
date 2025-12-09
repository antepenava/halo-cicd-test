-- liquibase formatted sql
-- changeset HALO:1764328932217 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_study_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_study_delete_log_pk.sql:null:e44b0b727a0ccff050a9ce9ec070c1e31f75bfcf:create

create sequence halo.seq_gom_study_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

