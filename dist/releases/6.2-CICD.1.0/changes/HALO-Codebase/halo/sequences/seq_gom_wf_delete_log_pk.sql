-- liquibase formatted sql
-- changeset HALO:1764328932944 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_wf_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_wf_delete_log_pk.sql:null:3c38b0f8c726445eb5a3f1a56f95e0ffb77561ac:create

create sequence halo.seq_gom_wf_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

