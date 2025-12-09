-- liquibase formatted sql
-- changeset HALO:1764328928712 stripComments:false  logicalFilePath:HALO-Codebase\halo\sequences\seq_gom_kpi_data_tasks_org_pk.sql
-- sqlcl_snapshot src/database/halo/sequences/seq_gom_kpi_data_tasks_org_pk.sql:null:0d0674419bf5dfdcebf829426c47324370a6243d:create

create sequence halo.seq_gom_kpi_data_tasks_org_pk minvalue 1 maxvalue 9999999999999999999999999999 increment by 1 /* start with n */
nocache order nocycle nokeep noscale global;

