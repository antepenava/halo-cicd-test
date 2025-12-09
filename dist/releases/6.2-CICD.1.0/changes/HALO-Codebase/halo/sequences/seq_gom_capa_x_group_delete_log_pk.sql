-- liquibase formatted sql
-- changeset HALO:1764328923105 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_capa_x_group_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_capa_x_group_delete_log_pk.sql:null:d672a95f476789835b48193b1110d2df99ff571f:create

create sequence halo.seq_gom_capa_x_group_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

