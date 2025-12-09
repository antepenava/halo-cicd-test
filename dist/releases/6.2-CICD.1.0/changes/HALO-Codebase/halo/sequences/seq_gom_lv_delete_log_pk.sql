-- liquibase formatted sql
-- changeset HALO:1764328928906 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_lv_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_lv_delete_log_pk.sql:null:1849cc787713c363cc6e0a7488a3073befffc527:create

create sequence halo.seq_gom_lv_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */ nocache
order nocycle nokeep noscale global;

