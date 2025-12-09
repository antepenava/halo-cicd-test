-- liquibase formatted sql
-- changeset HALO:1764328923164 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_capa_x_task_delete_log_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_capa_x_task_delete_log_pk.sql:null:b85ef1b3016db1f737a5e6325eef6b04b383d9fe:create

create sequence halo.seq_gom_capa_x_task_delete_log_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

