-- liquibase formatted sql
-- changeset HALO:1764328928837 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_kpi_weekly_process_mat_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_kpi_weekly_process_mat_pk.sql:null:f814e1ad8f068a0eb7d7c0e4ca6ce7e366d89afd:create

create sequence halo.seq_gom_kpi_weekly_process_mat_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

